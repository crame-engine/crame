require "sdl3"
require "bit_array"

# The `Joystick` class is a class used to detect any controller and its inputs.
#
# Optionally, if the joystick can be considered as a gamepad, some additional
# methods can be used (basically the ones related to gamepad inputs).
#
# On the contrary to the input modules like `Keyboard` or `Mouse`, `Joystick`
# is considered as a class. This is mainly because, in a game, you might want
# to use several controllers, for example for local multiplayer games.
class Crame::Joystick
  # An exception raised when the joystick is not treated as a gamepad.
  #
  # This is basically used by the joystick class for gamepad related methods.
  class NotGamepadError < Exception
    def initialize(message = "Joystick is not recognized as a gamepad")
      super message
    end
  end

  # An enum listing all the possible buttons used for gamepad inputs.
  enum GamepadButton
    South         = LibSdl3::GamepadButton::South
    East          = LibSdl3::GamepadButton::East
    West          = LibSdl3::GamepadButton::West
    North         = LibSdl3::GamepadButton::North
    Back          = LibSdl3::GamepadButton::Back
    Guide         = LibSdl3::GamepadButton::Guide
    Start         = LibSdl3::GamepadButton::Start
    LeftStick     = LibSdl3::GamepadButton::LeftStick
    RightStick    = LibSdl3::GamepadButton::RightStick
    LeftShoulder  = LibSdl3::GamepadButton::LeftShoulder
    RightShoulder = LibSdl3::GamepadButton::RightShoulder
    DpadUp        = LibSdl3::GamepadButton::DpadUp
    DpadDown      = LibSdl3::GamepadButton::DpadDown
    DpadLeft      = LibSdl3::GamepadButton::DpadLeft
    DpadRight     = LibSdl3::GamepadButton::DpadRight
    RightPaddle1  = LibSdl3::GamepadButton::RightPaddle1
    LeftPaddle1   = LibSdl3::GamepadButton::LeftPaddle1
    RightPaddle2  = LibSdl3::GamepadButton::RightPaddle2
    LeftPaddle2   = LibSdl3::GamepadButton::LeftPaddle2
  end

  # An enum listing all the possible axes used for gamepad input.
  enum GamepadAxis
    Leftx        = LibSdl3::GamepadAxis::Leftx
    Lefty        = LibSdl3::GamepadAxis::Lefty
    Rightx       = LibSdl3::GamepadAxis::Rightx
    Righty       = LibSdl3::GamepadAxis::Righty
    LeftTrigger  = LibSdl3::GamepadAxis::LeftTrigger
    RightTrigger = LibSdl3::GamepadAxis::RightTrigger
  end

  # Returns a list of joysticks connected to the device.
  #
  # Since a joystick is automatically instanciated when connected (and thus
  # since the constructor is not directly accessible), this is the only
  # method you can use to retrieve all detected joysticks.
  class_getter joysticks : Array(self) = [] of self
  protected property current_joystick_state : BitArray
  protected property previous_joystick_state : BitArray
  protected property current_gamepad_state : BitArray
  protected property previous_gamepad_state : BitArray

  protected getter joystick_id : LibSdl3::JoystickID

  protected def initialize(@joystick_id)
    @joystick = LibSdl3.open_joystick @joystick_id
    @gamepad = if LibSdl3.is_gamepad(@joystick_id) == 1
                 LibSdl3.open_gamepad @joystick_id
               else
                 Pointer(LibSdl3::Gamepad).null
               end
    @current_joystick_state = BitArray.new LibSdl3.get_num_joystick_buttons(@joystick)
    @previous_joystick_state = BitArray.new LibSdl3.get_num_joystick_buttons(@joystick)
    @current_gamepad_state = BitArray.new LibSdl3::GamepadButton::Count.to_u32
    @previous_gamepad_state = BitArray.new LibSdl3::GamepadButton::Count.to_u32
  end

  def close
    unless @gamepad.null?
      LibSdl3.close_gamepad @gamepad
      @gamepad = Pointer(LibSdl3::Gamepad).null
    end

    unless @joystick.null?
      LibSdl3.close_joystick @joystick
      @joystick = Pointer(LibSdl3::Joystick).null
    end
  end

  # Returns `true` if the joystick button is held down, `false` otherwise.
  def down?(button : Int32) : Bool
    @current_joystick_state[button]
  end

  # Returns `true` if the joystick button is pressed, `false` otherwise.
  def pressed?(button : Int32) : Bool
    @current_joystick_state[button] && !@previous_joystick_state[button]
  end

  # Returns `true` if the joystick button is released, `false` otherwise.
  def released?(button : Int32) : Bool
    !@current_joystick_state[button] && @previous_joystick_state[button]
  end

  # Returns the state of the current axis.
  def axis(axis : Int32) : Float64
    LibSdl3.get_joystick_axis(@joystick, axis) / Int16::MAX
  end

  # Returns `true` if the joystick is detected as a gamepad, `false` otherwise.
  def gamepad? : Bool
    !@gamepad.null?
  end

  # Returns `true` if the gamepad button is held down, `false` otherwise.
  def gamepad_down?(button : GamepadButton) : Bool
    raise NotGamepadError.new if !gamepad?

    @current_gamepad_state[button.to_u32]
  end

  # Returns `true` if the gamepad button is pressed, `false` otherwise.
  def gamepad_pressed?(button : GamepadButton) : Bool
    raise NotGamepadError.new if !gamepad?

    @current_gamepad_state[button.to_u32] && !@previous_gamepad_state[button.to_u32]
  end

  # Returns `true` if the gamepad button is released, `false` otherwise.
  def gamepad_released?(button : GamepadButton) : Bool
    raise NotGamepadError.new if !gamepad?

    !@current_gamepad_state[button.to_u32] && @previous_gamepad_state[button.to_u32]
  end

  # Returns the current state of the gamepad axis.
  def gamepad_axis(axis : GamepadAxis) : Float64
    raise NotGamepadError.new if !gamepad?

    LibSdl3.get_gamepad_axis(@gamepad, LibSdl3::GamepadAxis.from_value axis.value) / Int16::MAX
  end

  def to_unsafe
    @joystick
  end
end
