require "sdl3"

# The `Mouse` module contains all the functions that allow you to use your mouse in
# your game (mainly `down?`, `pressed?` and `released?`).
module Crame::Mouse
  extend self

  # The enum listing all the possible mouse buttons.
  enum MouseButton
    Left   = LibSdl3::MouseButtonFlags::Left
    Middle = LibSdl3::MouseButtonFlags::Middle
    Right  = LibSdl3::MouseButtonFlags::Right
    X1     = LibSdl3::MouseButtonFlags::X1
    X2     = LibSdl3::MouseButtonFlags::X2
  end

  protected class_property current_mouse_state = 0
  protected class_property previous_mouse_state = 0
  protected class_property mouse_wheel_x = 0.0f32
  protected class_property mouse_wheel_y = 0.0f32

  # Returns `true` if the `button` is held down, `false` otherwise.
  def down?(button : MouseButton) : Bool
    current_mouse_state & button.value != 0
  end

  # Returns `true` if the `button` has just been pressed, `false` otherwise.
  def pressed?(button : MouseButton) : Bool
    current_mouse_state & button.value != 0 && previous_mouse_state & button.value == 0
  end

  # Returns `true` if the `button` has just been released, `false` otherwise.
  def released?(button : MouseButton) : Bool
    current_mouse_state & button.value == 0 && previous_mouse_state & button.value != 0
  end

  # Retuns the position of the mouse relative to the window.
  #
  # NOTE: If the mouse exits the window, this method returns the latest position
  # registered before the mouse got out of the window.
  def position : Vector2
    LibSdl3.get_mouse_state out x, out y
    Vector2.new x, y
  end

  # Returns how much the mouse wheel has been scrolled.
  def wheel_scrolling : Vector2
    Vector2.new mouse_wheel_x, mouse_wheel_y
  end
end
