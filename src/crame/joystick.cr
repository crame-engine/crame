require "sdl3"
require "bit_array"

class Crame::Joystick
  class_getter joysticks : Array(self) = [] of self
  protected property current_joystick_state : BitArray
  protected property previous_joystick_state : BitArray

  protected getter joystick_id : LibSdl3::JoystickID

  protected def initialize(@joystick_id)
    @joystick = LibSdl3.open_joystick @joystick_id
    @current_joystick_state = BitArray.new LibSdl3.get_num_joystick_buttons(@joystick)
    @previous_joystick_state = BitArray.new LibSdl3.get_num_joystick_buttons(@joystick)
  end

  def finalize
    unless @joystick.null?
      LibSdl3.close_joystick @joystick
      @joystick = Pointer(LibSdl3::Joystick).null
    end
  end

  def down?(button : Int32) : Bool
    @current_joystick_state[button]
  end

  def pressed?(button : Int32) : Bool
    @current_joystick_state[button] && !@previous_joystick_state[button]
  end

  def released?(button : Int32) : Bool
    !@current_joystick_state[button] && @previous_joystick_state[button]
  end

  def axis(axis : Int32) : Float64
    LibSdl3.get_joystick_axis(@joystick, axis) / Int16::MAX
  end

  def to_unsafe
    @joystick
  end
end
