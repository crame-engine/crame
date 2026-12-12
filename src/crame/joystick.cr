require "sdl3"

class Crame::Joystick
  class_getter joysticks = [] of self

  protected getter joystick_id : LibSdl3::JoystickID

  protected def initialize(@joystick_id)
    @joystick = LibSdl3.open_joystick @joystick_id
  end

  def finalize
    LibSdl3.close_joystick @joystick
  end

  def to_unsafe
    @joystick
  end
end
