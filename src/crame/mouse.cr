require "sdl3"

module Crame::Mouse
  extend self

  enum MouseButton
    Left   = LibSdl3::MouseButtonFlags::Left
    Middle = LibSdl3::MouseButtonFlags::Middle
    Right  = LibSdl3::MouseButtonFlags::Right
    X1     = LibSdl3::MouseButtonFlags::X1
    X2     = LibSdl3::MouseButtonFlags::X2
  end

  protected class_property current_mouse_state = 0
  protected class_property previous_mouse_state = 0

  def down?(button : MouseButton) : Bool
    current_mouse_state & button.value != 0
  end

  def pressed?(button : MouseButton) : Bool
    current_mouse_state & button.value != 0 && previous_mouse_state & button.value == 0
  end

  def released?(button : MouseButton) : Bool
    current_mouse_state & button.value == 0 && previous_mouse_state & button.value != 0
  end

  def position : Vector2
    LibSdl3.get_mouse_state out x, out y
    Vector2.new x, y
  end
end
