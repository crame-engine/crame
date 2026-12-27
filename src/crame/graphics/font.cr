require "sdl3"
require "sdl3/ttf"

# A `Font` is an object you put into your `Text` to style it (and make it visible).
class Crame::Font
  # An enum flag listing all possible style for the `Font`.
  @[Flags]
  enum Style
    Normal        = LibSdl3TTF::STYLE_NORMAL
    Bold          = LibSdl3TTF::STYLE_BOLD
    Italic        = LibSdl3TTF::STYLE_ITALIC
    Underline     = LibSdl3TTF::STYLE_UNDERLINE
    Strikethrough = LibSdl3TTF::STYLE_STRIKETHROUGH
  end

  # Creates a new `Font` located to the given `path`.
  def initialize(path : String | Path, size : Float64 = 12)
    @font = LibSdl3TTF.open_font "#{path}", size
    raise File::NotFoundError.new("Font not found", file: path) if @font == Pointer(LibSdl3TTF::Font).null
  end

  def finalize
    LibSdl3TTF.close_font @font
  end

  # Returns the style of `self`.
  def style : Style
    LibSdl3TTF.get_font_style @font
  end

  # Sets the new font style onto `self`.
  def style=(style : Style)
    LibSdl3TTF.set_font_style @font, style
  end

  # Returns `true` if `self` has kerning support, `false` otherwise.
  def kerning? : Bool
    LibSdl3TTF.get_font_kerning(@font) == 1
  end

  # Toggles whether `self` should support kerning or not.
  def kerning=(kerning : Bool)
    LibSdl3TTF.set_font_kerning @font, kerning ? 1 : 0
  end

  def to_unsafe : LibSdl3TTF::Font*
    @font
  end
end
