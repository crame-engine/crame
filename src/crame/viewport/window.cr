require "../math/vector2"
require "sdl3"

# A `Window` is where anything happening in the game will be drawn on.
#
# When creating an instance of your `Game`, a window is created automatically and is used
# as a main window.
#
# NOTE: Currently, creating new windows alongside the main one is not supported.
class Crame::Window
  def initialize(title : String, width : Int32, height : Int32)
    LibSdl3.gl_set_attribute LibSdl3::GLAttr::ContextMajorVersion, 2
    LibSdl3.gl_set_attribute LibSdl3::GLAttr::ContextMinorVersion, 1
    LibSdl3.gl_set_attribute LibSdl3::GLAttr::ContextProfileMask, LibSdl3::GLProfile::Core
    @window = LibSdl3.create_window title, width, height, LibSdl3::WindowFlags::Opengl
    @context = LibSdl3.gl_create_context @window
    @closed = false
    display_mode = LibSdl3.get_current_display_mode LibSdl3.get_primary_display
    LibSdl3.set_window_fullscreen_mode @window, display_mode
  end

  def finalize
    close unless @closed
  end

  def close
    LibSdl3.gl_destroy_context @context
    LibSdl3.destroy_window @window
    @closed = true
  end

  # Return the title of the window.
  def title : String
    String.new LibSdl3.get_window_title(@window)
  end

  # Sets a new title for the window.
  def title=(title : String)
    LibSdl3.set_window_title @window, title
  end

  # Returns `true` if the window is resizable, `false` otherwise.
  def resizable : Bool
    LibSdl3.get_window_flags(@window) & LibSdl3::WindowFlags::Resizable == LibSdl3::WindowFlags::Resizable
  end

  # Adds/Removes a flag on the window to make it resizable.
  def resizable=(resizable : Bool)
    LibSdl3.set_window_resizable @window, resizable ? 1 : 0
  end

  # Returns `true` if the window can be put on top of others, `false` otherwise.
  #
  # NOTE: On Wayland, this method always returns `false`.
  def always_on_top : Bool
    LibSdl3.get_window_flags(@window) & LibSdl3::WindowFlags::AlwaysOnTop == LibSdl3::WindowFlags::AlwaysOnTop
  end

  # Adds/Removes a flag on the window so that it can be put on top of others.
  #
  # NOTE: On Wayland, this method is a no-op.
  def always_on_top=(always_on_top : Bool)
    LibSdl3.set_window_always_on_top @window, always_on_top ? 1 : 0
  end

  # Returns `true` if the window is a borderless window, `false` otherwise.
  def borderless : Bool
    LibSdl3.get_window_flags(@window) & LibSdl3::WindowFlags::Borderless == LibSdl3::WindowFlags::Borderless
  end

  # Adds/Removes a flag on the window to make it borderless.
  def borderless=(borderless : Bool)
    LibSdl3.set_window_bordered @window, borderless ? 0 : 1
  end

  # Returns `true` if the window is a fullscreen window, `false` otherwise.
  def fullscreen : Bool
    LibSdl3.get_window_flags(@window) & LibSdl3::WindowFlags::Fullscreen == LibSdl3::WindowFlags::Fullscreen
  end

  # Adds/Removes a flag on the window to make it a fullscreen window.
  #
  # NOTE: Currently, only exclusive fullscreen is supported.
  def fullscreen=(fullscreen : Bool)
    LibSdl3.set_window_fullscreen @window, fullscreen ? 1 : 0
    LibSdl3.sync_window @window
  end

  # Returns the size of the window.
  def size : Vector2
    LibSdl3.get_window_size @window, out w, out h
    Vector2.new w, h
  end

  # Affects a new size for the window.
  def size=(size : Vector2)
    raise ArgumentError.new("size value must be positive") if size.x <= 0 || size.y <= 0

    LibSdl3.set_window_size @window, size.x.to_i, size.y.to_i
  end

  # Returns the position of the window.
  def position : Vector2
    LibSdl3.get_window_position @window, out x, out y
    Vector2.new x, y
  end

  # Affects a new position for the window.
  #
  # NOTE: On Wayland, this method is a no-op.
  def position=(position : Vector2)
    LibSdl3.set_window_position @window, position.x.to_i, position.y.to_i
  end

  # Adds a new icon for the window.
  #
  # NOTE: On Wayland, this can work only if you have support for the
  # `xdg-toplevel-icon-v1` protocol. Otherwise you'll have to create a
  # `.desktop` file for the game, and affects the icon path here.
  def icon=(path : String | Path)
    icon = LibSdl3Image.load "#{path}"
    LibSdl3.set_window_icon @window, icon
    LibSdl3.destroy_surface icon
  end

  def to_unsafe
    @window
  end

  protected def swap
    LibSdl3.gl_swap_window @window
  end

  protected def framebuffer_size : Vector2
    LibSdl3.get_window_size_in_pixels @window, out w, out h
    Vector2.new w, h
  end
end
