require "../math/vector2"
require "../math/color"
require "opengl"

# The `Drawable` mixin contains all the common methods for anything that can be drawn in
# the window.
module Crame::Drawable
  # Returns the size of `self`.
  getter size : Vector2

  def finalize
    LibGL.delete_textures 1, pointerof(@handle)
  end

  # Draws `self` into the window, given its `position`.
  #
  # By default, the `position` you pass in this method is relative to the top-left corner
  # of `self`, unless `origin` is set.
  #
  # Changing the `scale` parameter doesn't change the internal `size` of `self`.
  def draw(position : Vector2, angle : Float = 0.0, origin : Vector2 = Vector2.new(0, 0), scale : Vector2 = Vector2.new(1, 1), color : Color = Color.new(1, 1, 1, 1))
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, @handle
    LibGL.push_matrix
    LibGL.translate_d position.x, position.y, 0.0
    LibGL.rotate_d angle * (180 / Math::PI), 0.0, 0.0, 1.0
    LibGL.scale_d scale.x, scale.y, 1.0
    LibGL.translate_d -2 * origin.x.round, -2 * origin.y.round, 0.0
    LibGL.begin LibGL::PrimitiveType::Quads
    LibGL.color_4d color.r, color.g, color.b, color.a
    LibGL.tex_coord_2d 0, 0
    LibGL.vertex_2d origin.x, origin.y
    LibGL.tex_coord_2d 1, 0
    LibGL.vertex_2d origin.x + size.x, origin.y
    LibGL.tex_coord_2d 1, 1
    LibGL.vertex_2d origin.x + size.x, origin.y + size.y
    LibGL.tex_coord_2d 0, 1
    LibGL.vertex_2d origin.x, origin.y + size.y
    LibGL.end
    LibGL.flush
    LibGL.pop_matrix
    LibGL.bind_texture LibGL::TextureTarget::Texture2D, 0
  end
end
