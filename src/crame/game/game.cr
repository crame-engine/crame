require "../math/vector2"
require "../viewport/window"
require "../input/keyboard"
require "../input/mouse"
require "../input/joystick"
require "sdl3"
require "sdl3/ttf"
require "opengl"

# `Game` is the class used to represent the main entry point of your game. This is what
# your game code will inherit from.
#
# In the class inheriting `Game`, there are some useful methods and callbacks that you
# can (and should) define to make your game run:
# * `Game.initialize`: The constructor of your game, where you declare the needed
# variables before your game starts. This is also where you call the parent constructor
# via `super` (this is essential, otherwise the game won't be able to run). In particular,
# the `super` call is used to create the main window.
# * `Game.update(dt : Time::Span)`: The callback that handles the game's logic. Everything
# you put in here should be used to update the state of your game (for example moving your
# character when you hold down a key of your keyboard). The `dt` parameter in the callback
# refers to the elapsed time since the previous frame. Useful if you want a smooth
# animation, independently from your monitor's refresh rate.
# * `Game.physics_update(dt : Time::Span)`: Same as `Game.update(dt : Time::Span)`, but is
# more meant to interact with the physics engine. The only difference is that the `dt`
# parameter is guaranteed to be a fixed value. Useful if you want determinism in your
# simulation.
# * `Game.draw`: The callback that tells the game what to render in your window. This is where
# you want to draw anything that can be drawable.
#
# WARNING: Mixing methods to the callbacks they shouldn't belong to (for example, putting
# in `Game.draw` what should be in `Game.update(dt : Time::Span)`) may result in unexpected
# behaviours.
class Crame::Game
  # Returns the main window of the game.
  getter window : Window

  # Creates a new instance of the game.
  #
  # This constructor is used to create the main window, where everything related to the game
  # will be handled and rendered.
  #
  # NOTE: When redefined by the class inheriting this one in the form of `Game.initialize`,
  # this constructor must be called as a `super` method.
  def initialize(title : String, size : Vector2)
    raise ArgumentError.new("size vector must be positive") if size.x <= 0 || size.y <= 0

    LibSdl3.init LibSdl3::InitFlags[Video, Joystick, Gamepad]
    at_exit { LibSdl3.quit }
    LibSdl3TTF.init
    at_exit { LibSdl3TTF.quit }
    @window = Window.new title, size.x.to_i, size.y.to_i
    LibSdl3.gl_set_swap_interval 1
  end

  # Makes the game run its main loop.
  def run
    last_frame_time = Time.instant
    accumulator = 0.0
    fixed_dt = 1 / 60
    LibGL.enable LibGL::EnableCap::Texture2D
    LibGL.enable LibGL::EnableCap::Blend
    LibGL.blend_func LibGL::BlendingFactor::SrcAlpha, LibGL::BlendingFactor::OneMinusSrcAlpha
    loop do
      if LibSdl3.poll_event out event
        break if event.type == LibSdl3::EventType::Quit

        check_event event
      end

      current_time = Time.instant
      dt = current_time - last_frame_time
      self.update dt if responds_to? :update
      accumulator += dt.total_seconds
      while accumulator >= fixed_dt
        self.physics_update fixed_dt.seconds if responds_to? :physics_update
        accumulator -= fixed_dt
      end

      last_frame_time = current_time
      Keyboard.previous_key_state = Keyboard.current_key_state.dup
      Mouse.previous_mouse_state = Mouse.current_mouse_state
      Mouse.mouse_wheel_x = 0.0f32
      Mouse.mouse_wheel_y = 0.0f32
      Joystick.joysticks.each do |joystick|
        joystick.previous_joystick_state = joystick.current_joystick_state.dup
        joystick.previous_gamepad_state = joystick.current_gamepad_state.dup
      end
      LibGL.clear_color 0.0, 0.0, 0.0, 0.0
      LibGL.clear LibGL::ClearBufferMask[ColorBuffer, DepthBuffer]
      LibGL.viewport 0, 0, @window.framebuffer_size.x, @window.framebuffer_size.y
      LibGL.matrix_mode LibGL::MatrixMode::Projection
      LibGL.load_identity
      LibGL.ortho 0, @window.size.x, @window.size.y, 0, -1, 1
      LibGL.matrix_mode LibGL::MatrixMode::Modelview
      LibGL.load_identity
      LibGL.tex_env_f LibGL::TextureEnvTarget::TextureEnv, LibGL::TextureEnvParameter::TextureEnvMode, LibGL::TextureEnvMode::Modulate
      self.draw if responds_to? :draw
      @window.swap
    end

    unless (joysticks = Joystick.joysticks).empty?
      joysticks.each &.close
    end

    LibGL.disable LibGL::EnableCap::Blend
    LibGL.disable LibGL::EnableCap::Texture2D
    @window.close
  ensure
    GC.collect
  end

  private def check_event(event)
    check_keyboard_event event
    check_mouse_event event
    check_joystick_event event
  end

  private def check_keyboard_event(event)
    case event.type
    when LibSdl3::EventType::KeyDown
      Keyboard.current_key_state[Keyboard.key_values.index! event.keyboard.key.to_u32] = true
    when LibSdl3::EventType::KeyUp
      Keyboard.current_key_state[Keyboard.key_values.index! event.keyboard.key.to_u32] = false
    end
  end

  private def check_mouse_event(event)
    case event.type
    when LibSdl3::EventType::MouseButtonDown
      Mouse.current_mouse_state |= (1 << (event.mouse_button.button - 1))
    when LibSdl3::EventType::MouseButtonUp
      Mouse.current_mouse_state &= ~(1 << (event.mouse_button.button - 1))
    when LibSdl3::EventType::MouseWheel
      Mouse.mouse_wheel_x = event.mouse_wheel.x
      Mouse.mouse_wheel_y = event.mouse_wheel.y
    end
  end

  private def check_joystick_event(event)
    case event.type
    when LibSdl3::EventType::JoystickAdded
      Joystick.joysticks.<<(Joystick.new event.joy_device.which).uniq!
    when LibSdl3::EventType::JoystickRemoved
      joystick = Joystick.joysticks.find! { |j| j.joystick_id == event.joy_device.which }
      Joystick.joysticks.reject! &.==(joystick)
      joystick.close
    when LibSdl3::EventType::JoystickButtonDown
      joystick = Joystick.joysticks.find! { |j| j.joystick_id == event.joy_button.which }
      joystick.current_joystick_state[event.joy_button.button] = true
    when LibSdl3::EventType::JoystickButtonUp
      joystick = Joystick.joysticks.find! { |j| j.joystick_id == event.joy_button.which }
      joystick.current_joystick_state[event.joy_button.button] = false
    when LibSdl3::EventType::GamepadButtonDown
      joystick = Joystick.joysticks.find! { |j| j.joystick_id == event.gamepad_button.which }
      joystick.current_gamepad_state[event.gamepad_button.button] = true
    when LibSdl3::EventType::GamepadButtonUp
      joystick = Joystick.joysticks.find! { |j| j.joystick_id == event.gamepad_button.which }
      joystick.current_gamepad_state[event.gamepad_button.button] = false
    end
  end
end
