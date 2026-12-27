require "bit_array"
require "sdl3"

# The `Keyboard` module contains all the functions that allow you to use your keyboard
# in your game (mainly `down?`, `pressed?` and `released?`).
module Crame::Keyboard
  extend self

  # The enum containing all the possible key usable on the keyboard.
  enum Key
    Enter         = LibSdl3::Keycode::Return
    Escape        = LibSdl3::Keycode::Escape
    Backspace     = LibSdl3::Keycode::Backspace
    Tab           = LibSdl3::Keycode::Tab
    Space         = LibSdl3::Keycode::Space
    Exclaim       = LibSdl3::Keycode::Exclaim
    DBLApostrophe = LibSdl3::Keycode::DBLApostrophe
    Hash          = LibSdl3::Keycode::Hash
    Dollar        = LibSdl3::Keycode::Dollar
    Percent       = LibSdl3::Keycode::Percent
    Ampersand     = LibSdl3::Keycode::Ampersand
    Apostrophe    = LibSdl3::Keycode::Apostrophe
    LeftParen     = LibSdl3::Keycode::Leftparen
    RightParen    = LibSdl3::Keycode::Rightparen
    Asterisk      = LibSdl3::Keycode::Asterisk
    Plus          = LibSdl3::Keycode::Plus
    Comma         = LibSdl3::Keycode::Comma
    Minus         = LibSdl3::Keycode::Minus
    Period        = LibSdl3::Keycode::Period
    Slash         = LibSdl3::Keycode::Slash
    Key0          = LibSdl3::Keycode::N0
    Key1          = LibSdl3::Keycode::N1
    Key2          = LibSdl3::Keycode::N2
    Key3          = LibSdl3::Keycode::N3
    Key4          = LibSdl3::Keycode::N4
    Key5          = LibSdl3::Keycode::N5
    Key6          = LibSdl3::Keycode::N6
    Key7          = LibSdl3::Keycode::N7
    Key8          = LibSdl3::Keycode::N8
    Key9          = LibSdl3::Keycode::N9
    Colon         = LibSdl3::Keycode::Colon
    Semicolon     = LibSdl3::Keycode::Semicolon
    Less          = LibSdl3::Keycode::Less
    Equal         = LibSdl3::Keycode::Equals
    Greater       = LibSdl3::Keycode::Greater
    Question      = LibSdl3::Keycode::Question
    At            = LibSdl3::Keycode::At
    LeftBracket   = LibSdl3::Keycode::Leftbracket
    Backslash     = LibSdl3::Keycode::Backslash
    RightBracket  = LibSdl3::Keycode::Rightbracket
    Caret         = LibSdl3::Keycode::Caret
    Underscore    = LibSdl3::Keycode::Underscore
    Grave         = 0xb2
    A             = LibSdl3::Keycode::A
    B             = LibSdl3::Keycode::B
    C             = LibSdl3::Keycode::C
    D             = LibSdl3::Keycode::D
    E             = LibSdl3::Keycode::E
    F             = LibSdl3::Keycode::F
    G             = LibSdl3::Keycode::G
    H             = LibSdl3::Keycode::H
    I             = LibSdl3::Keycode::I
    J             = LibSdl3::Keycode::J
    K             = LibSdl3::Keycode::K
    L             = LibSdl3::Keycode::L
    M             = LibSdl3::Keycode::M
    N             = LibSdl3::Keycode::N
    O             = LibSdl3::Keycode::O
    P             = LibSdl3::Keycode::P
    Q             = LibSdl3::Keycode::Q
    R             = LibSdl3::Keycode::R
    S             = LibSdl3::Keycode::S
    T             = LibSdl3::Keycode::T
    U             = LibSdl3::Keycode::U
    V             = LibSdl3::Keycode::V
    W             = LibSdl3::Keycode::W
    X             = LibSdl3::Keycode::X
    Y             = LibSdl3::Keycode::Y
    Z             = LibSdl3::Keycode::Z
    LeftBrace     = LibSdl3::Keycode::Leftbrace
    Pipe          = LibSdl3::Keycode::Pipe
    RightBrace    = LibSdl3::Keycode::Rightbrace
    Tilde         = LibSdl3::Keycode::Tilde
    Delete        = LibSdl3::Keycode::Delete
    CapsLock      = LibSdl3::Keycode::Capslock
    F1            = LibSdl3::Keycode::F1
    F2            = LibSdl3::Keycode::F2
    F3            = LibSdl3::Keycode::F3
    F4            = LibSdl3::Keycode::F4
    F5            = LibSdl3::Keycode::F5
    F6            = LibSdl3::Keycode::F6
    F7            = LibSdl3::Keycode::F7
    F8            = LibSdl3::Keycode::F8
    F9            = LibSdl3::Keycode::F9
    F10           = LibSdl3::Keycode::F10
    F11           = LibSdl3::Keycode::F11
    F12           = LibSdl3::Keycode::F12
    PrintScreen   = LibSdl3::Keycode::Printscreen
    ScrollLock    = LibSdl3::Keycode::Scrolllock
    Pause         = LibSdl3::Keycode::Pause
    Insert        = LibSdl3::Keycode::Insert
    Home          = LibSdl3::Keycode::Home
    PageUp        = LibSdl3::Keycode::Pageup
    End           = LibSdl3::Keycode::End
    PageDown      = LibSdl3::Keycode::Pagedown
    Right         = LibSdl3::Keycode::Right
    Left          = LibSdl3::Keycode::Left
    Down          = LibSdl3::Keycode::Down
    Up            = LibSdl3::Keycode::Up
    NumLock       = LibSdl3::Keycode::Numlockclear
    KpDivide      = LibSdl3::Keycode::KPDivide
    KpMultiply    = LibSdl3::Keycode::KPMultiply
    KpMinus       = LibSdl3::Keycode::KPMinus
    KpPlus        = LibSdl3::Keycode::KPPlus
    KpEnter       = LibSdl3::Keycode::KPEnter
    Kp1           = LibSdl3::Keycode::KP1
    Kp2           = LibSdl3::Keycode::KP2
    Kp3           = LibSdl3::Keycode::KP3
    Kp4           = LibSdl3::Keycode::KP4
    Kp5           = LibSdl3::Keycode::KP5
    Kp6           = LibSdl3::Keycode::KP6
    Kp7           = LibSdl3::Keycode::KP7
    Kp8           = LibSdl3::Keycode::KP8
    Kp9           = LibSdl3::Keycode::KP9
    Kp0           = LibSdl3::Keycode::KP0
    KpPeriod      = LibSdl3::Keycode::KPPeriod
    KpEqual       = LibSdl3::Keycode::KPEquals
    LeftCtrl      = LibSdl3::Keycode::LCtrl
    LeftShift     = LibSdl3::Keycode::LShift
    LeftAlt       = LibSdl3::Keycode::LAlt
    LeftSuper     = LibSdl3::Keycode::LGui
    RightCtrl     = LibSdl3::Keycode::RCtrl
    RightShift    = LibSdl3::Keycode::RShift
    RightAlt      = LibSdl3::Keycode::RAlt
    RightSuper    = LibSdl3::Keycode::RGui
    Mode          = LibSdl3::Keycode::Mode
  end

  protected class_getter key_values : Array(UInt32) = Key.values.map(&.value.to_u32)
  protected class_property current_key_state = BitArray.new Key.names.size + 1
  protected class_property previous_key_state = BitArray.new Key.names.size + 1

  # Returns `true` if the `key` is held down, `false` otherwise.
  def down?(key : Key) : Bool
    current_key_state[key_values.index! key.value]
  end

  # Returns `true` if the `key` has just been pressed, `false` otherwise.
  def pressed?(key : Key) : Bool
    current_key_state[key_values.index! key.value] && !previous_key_state[key_values.index! key.value]
  end

  # Returns `true` if the `key` has just been released, `false` otherwise.
  def released?(key : Key) : Bool
    !current_key_state[key_values.index! key.value] && previous_key_state[key_values.index! key.value]
  end
end
