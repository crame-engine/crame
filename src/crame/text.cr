require "./drawable"
require "./font"
require "sdl3"
require "opengl"

class Crame::Text
  include Drawable

  def initialize(string : String, font : Font)
    LibGL.gen_textures 1, out @handle
    @engine = LibSdl3TTF.create_surface_text_engine
    @text = LibSdl3TTF.create_text @engine, font.to_unsafe, string, 0
    LibSdl3TTF.get_text_size @text, out w, out h
    text_surface = LibSdl3.create_surface w, h, LibSdl3::PixelFormat::Rgba32
    LibSdl3TTF.draw_surface_text @text, 0, 0, text_surface
    image = LibSdl3.create_surface text_surface.value.w, text_surface.value.h, LibSdl3::PixelFormat::Rgba32
    @size = Vector2.new image.value.w, image.value.h
    LibSdl3.get_surface_alpha_mod text_surface, out alpha
    LibSdl3.set_surface_alpha_mod text_surface, 0xFF
    LibSdl3.get_surface_blend_mode text_surface, out blend
    LibSdl3.set_surface_blend_mode text_surface, LibSdl3::BlendMode::None
    area = uninitialized LibSdl3::Rect
    area.x = 0
    area.y = 0
    area.w = @size.x
    area.h = @size.y
    LibSdl3.blit_surface text_surface, pointerof(area), image, pointerof(area)
    LibSdl3.set_surface_alpha_mod text_surface, alpha
    LibSdl3.set_surface_blend_mode text_surface, blend
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, @handle
    LibGL.tex_parameter_i LibGL::TextureTarget::Texture2D, LibGL::TextureParameterName::TextureMagFilter, LibGL::TextureMagFilter::Linear
    LibGL.tex_parameter_i LibGL::TextureTarget::Texture2D, LibGL::TextureParameterName::TextureMinFilter, LibGL::TextureMinFilter::Linear
    LibGL.tex_image_2d LibGL::TextureTarget::Texture2D, 0, LibGL::InternalFormat::RGBA, @size.x, @size.y, 0, LibGL::PixelFormat::RGBA, LibGL::PixelType::UnsignedByte, image.value.pixels
    LibSdl3.destroy_surface image
    LibSdl3.destroy_surface text_surface
  end

  def finalize
    LibSdl3TTF.destroy_text @text
    LibSdl3TTF.destroy_surface_text_engine @engine
    super
  end
end
