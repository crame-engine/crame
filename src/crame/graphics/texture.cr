require "./drawable"
require "sdl3"
require "sdl3/image"
require "opengl"

# A `Texture` is a `Drawable` element that represent an image.
#
# Currently, only JPEG and PNG images are tested and proven to work. But theorically,
# all image format should do the trick.
class Crame::Texture
  include Drawable

  # Creates a new `Texture` given its `path`.
  def initialize(path : String | Path)
    image = LibSdl3Image.load "#{path}"
    raise File::NotFoundError.new("Image not found", file: path) if image == Pointer(LibSdl3::Surface).null

    surface = LibSdl3.convert_surface image, LibSdl3::PixelFormat::Rgba32
    LibGL.gen_textures 1, out @handle
    @size = Vector2.new surface.value.w, surface.value.h
    details = LibSdl3.get_pixel_format_details surface.value.format
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, @handle
    LibGL.tex_parameter_i LibGL::TextureTarget::Texture2D, LibGL::TextureParameterName::TextureMagFilter, LibGL::TextureMagFilter::Linear
    LibGL.tex_parameter_i LibGL::TextureTarget::Texture2D, LibGL::TextureParameterName::TextureMinFilter, LibGL::TextureMinFilter::Linear
    pixel_format = (details.value.rmask == 0x000000FF) ? LibGL::PixelFormat::RGBA : LibGL::PixelFormat::BGRA
    LibGL.tex_image_2d LibGL::TextureTarget::Texture2D, 0, LibGL::InternalFormat::RGBA, @size.x, @size.y, 0, pixel_format, LibGL::PixelType::UnsignedByte, surface.value.pixels
    LibSdl3.destroy_surface surface
    LibSdl3.destroy_surface image
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, 0
  end
end
