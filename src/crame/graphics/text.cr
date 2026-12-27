require "./drawable"
require "./font"
require "sdl3"
require "opengl"

# A `Text` is a `Drawable` element that represents a string of text.
#
# Any methods in this class is meant to modify the actual content of the text in any way.
class Crame::Text
  include Drawable

  # Creates a new `Text` given its content and `font`.
  def initialize(string : String, @font : Font)
    LibGL.gen_textures 1, out @handle
    @engine = LibSdl3TTF.create_surface_text_engine
    @text = LibSdl3TTF.create_text @engine, @font.to_unsafe, string, 0
    LibSdl3TTF.get_text_size @text, out w, out h
    text_surface = LibSdl3.create_surface w, h, LibSdl3::PixelFormat::Rgba32
    LibSdl3TTF.draw_surface_text @text, 0, 0, text_surface
    @size = Vector2.new w, h
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, @handle
    LibGL.tex_parameter_i LibGL::TextureTarget::Texture2D, LibGL::TextureParameterName::TextureMagFilter, LibGL::TextureMagFilter::Linear
    LibGL.tex_parameter_i LibGL::TextureTarget::Texture2D, LibGL::TextureParameterName::TextureMinFilter, LibGL::TextureMinFilter::Linear
    LibGL.tex_image_2d LibGL::TextureTarget::Texture2D, 0, LibGL::InternalFormat::RGBA, @size.x, @size.y, 0, LibGL::PixelFormat::RGBA, LibGL::PixelType::UnsignedByte, text_surface.value.pixels
    LibSdl3.destroy_surface text_surface
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, 0
  end

  def finalize
    LibSdl3TTF.destroy_text @text
    LibSdl3TTF.destroy_surface_text_engine @engine
    super
  end

  # Inserts a `string` of text on `self` at `offset`.
  def insert(offset : Int, string : String)
    LibSdl3TTF.insert_text_string @text, offset, string, 0
    reset_text
  end

  # Delete a substring on `self` given its `offset` and `length`, and returns it.
  def delete(offset : Int, length : Int) : String
    str = String.new(@text.value.text)[offset, length]
    LibSdl3TTF.delete_text_string @text, offset, length
    reset_text
    str
  end

  # Sets a new `text` on `self`.
  def text=(text : String)
    LibSdl3TTF.set_text_string @text, text, 0
    reset_text
  end

  # Sets a new `font` on `self`.
  def font=(@font : Font)
    LibSdl3TTF.set_text_font @text, @font.to_unsafe
    reset_text
  end

  # Appends a `text` at the end of `self`.
  def <<(text : String)
    LibSdl3TTF.append_text_string @text, text, 0
    reset_text
  end

  private def reset_text
    LibSdl3TTF.get_text_size @text, out w, out h
    text_surface = LibSdl3.create_surface w, h, LibSdl3::PixelFormat::Rgba32
    LibSdl3TTF.draw_surface_text @text, 0, 0, text_surface
    @size = Vector2.new w, h
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, @handle
    LibGL.tex_parameter_i LibGL::TextureTarget::Texture2D, LibGL::TextureParameterName::TextureMagFilter, LibGL::TextureMagFilter::Linear
    LibGL.tex_parameter_i LibGL::TextureTarget::Texture2D, LibGL::TextureParameterName::TextureMinFilter, LibGL::TextureMinFilter::Linear
    LibGL.tex_image_2d LibGL::TextureTarget::Texture2D, 0, LibGL::InternalFormat::RGBA, @size.x, @size.y, 0, LibGL::PixelFormat::RGBA, LibGL::PixelType::UnsignedByte, text_surface.value.pixels
    LibSdl3.destroy_surface text_surface
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, 0
  end
end
