require "sdl3"

class Crame::Font
  def initialize(path : String | Path, size : Float64 = 12)
    @font = LibSdl3TTF.open_font "#{path}", size
    raise File::NotFoundError.new("Font not found", file: path) if @font == Pointer(LibSdl3TTF::Font).null
  end

  def finalize
    LibSdl3TTF.close_font @font
  end

  def to_unsafe : LibSdl3TTF::Font*
    @font
  end
end
