require "../math/rect2"
require "../math/vector2"
require "../math/color"
require "opengl"

# The `Graphics` module is the module used to draw primitive shapes on the window.
module Crame::Graphics
  extend self

  # Draws a circle on the window given its `center` and `radius`.
  def circle(center : Vector2, radius : Number, fill : Bool = true, color : Color = Color.new(1.0, 1.0, 1.0, 1.0))
    mode = fill ? LibGL::PrimitiveType::TriangleFan : LibGL::PrimitiveType::LineLoop
    LibGL.begin mode
    LibGL.color_4d color.r, color.g, color.b, color.a
    0.upto 500 do |i|
      angle = 2 * Math::PI * i / 500
      LibGL.vertex_2d center.x + Math.cos(angle) * radius, center.y + Math.sin(angle) * radius
    end

    LibGL.end
    LibGL.flush
  end

  # Draws a `rect` on the window.
  def rectangle(rect : Rect2, fill : Bool = true, color : Color = Color.new(1.0, 1.0, 1.0, 1.0))
    mode = fill ? LibGL::PrimitiveType::Quads : LibGL::PrimitiveType::LineLoop
    LibGL.begin mode
    LibGL.color_4d color.r, color.g, color.b, color.a
    LibGL.vertex_2d rect.position.x, rect.position.y
    LibGL.vertex_2d rect.position.x + rect.size.x, rect.position.y
    LibGL.vertex_2d rect.position.x + rect.size.x, rect.position.y + rect.size.y
    LibGL.vertex_2d rect.position.x, rect.position.y + rect.size.y
    LibGL.end
    LibGL.flush
  end

  # Draws a line on the window given its `start_point` and `end_point`.
  def line(start_point : Vector2, end_point : Vector2, color : Color = Color.new(1.0, 1.0, 1.0, 1.0))
    LibGL.begin LibGL::PrimitiveType::Lines
    LibGL.color_4d color.r, color.g, color.b, color.a
    LibGL.vertex_2d start_point.x, start_point.y
    LibGL.vertex_2d end_point.x, end_point.y
    LibGL.end
    LibGL.flush
  end
end
