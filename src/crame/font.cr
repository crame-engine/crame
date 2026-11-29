require "sdl3"
require "sdl3/ttf"

class Crame::Font
  @[Flags]
  enum Style
    Normal = LibSdl3TTF::STYLE_NORMAL
    Bold = LibSdl3TTF::STYLE_BOLD
    Italic = LibSdl3TTF::STYLE_ITALIC
    Underline = LibSdl3TTF::STYLE_UNDERLINE
    Strikethrough = LibSdl3TTF::STYLE_STRIKETHROUGH
  end

  def initialize(path : String | Path, size : Float64 = 12)
    @font = LibSdl3TTF.open_font "#{path}", size
    raise File::NotFoundError.new("Font not found", file: path) if @font == Pointer(LibSdl3TTF::Font).null
  end

  def finalize
    LibSdl3TTF.close_font @font
  end

  def style : Style
    LibSdl3TTF.get_font_style @font
  end

  def style=(style : Style)
    LibSdl3TTF.set_font_style @font, style
  end

  def kerning? : Bool
    LibSdl3TTF.get_font_kerning(@font) == 1
  end

  def kerning=(kerning : Bool)
    LibSdl3TTF.set_font_kerning @font, kerning ? 1 : 0
  end

  def to_unsafe : LibSdl3TTF::Font*
    @font
  end
end
