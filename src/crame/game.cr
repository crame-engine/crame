require "./vector2"
require "./window"
require "./keyboard"
require "./mouse"
require "sdl3"
require "sdl3/ttf"
require "opengl"

class Crame::Game
  getter window : Window

  def initialize(title : String, size : Vector2)
    raise ArgumentError.new("size vector must be positive") if size.x <= 0 || size.y <= 0

    LibSdl3.init LibSdl3::InitFlags::Video
    at_exit { LibSdl3.quit }
    LibSdl3TTF.init
    at_exit { LibSdl3TTF.quit }
    @window = Window.new title, size.x.to_i, size.y.to_i
    LibSdl3.gl_set_swap_interval 1
  end

  def run
    last_frame_time = LibSdl3.get_ticks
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

      current_time = LibSdl3.get_ticks
      dt = current_time - last_frame_time
      self.update(dt.milliseconds) if responds_to? :update
      accumulator += dt
      while accumulator >= fixed_dt
        self.physics_update(fixed_dt.seconds) if responds_to? :physics_update
        accumulator -= fixed_dt
      end

      last_frame_time = current_time
      Keyboard.previous_key_state = Keyboard.current_key_state.dup
      Mouse.previous_mouse_state = Mouse.current_mouse_state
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

    LibGL.disable LibGL::EnableCap::Blend
    LibGL.disable LibGL::EnableCap::Texture2D
  end

  private def check_event(event)
    case event.type
    when LibSdl3::EventType::KeyDown
      Keyboard.current_key_state[Keyboard.key_values.index! event.keyboard.key.to_u32] = true
    when LibSdl3::EventType::KeyUp
      Keyboard.current_key_state[Keyboard.key_values.index! event.keyboard.key.to_u32] = false
    when LibSdl3::EventType::MouseButtonDown
      Mouse.current_mouse_state |= (1 << (event.mouse_button.button - 1))
    when LibSdl3::EventType::MouseButtonUp
      Mouse.current_mouse_state &= ~(1 << (event.mouse_button.button - 1))
    else
    end
  end
end
