require "./rect2"
require "./vector2"
require "opengl"

module Crame::Graphics
  extend self

  def circle(center : Vector2, radius : Number, fill : Bool = true)
    mode = fill ? LibGL::PrimitiveType::TriangleFan : LibGL::PrimitiveType::LineLoop
    LibGL.begin mode
    0.upto 500 do |i|
      angle = 2 * Math::PI * i / 500
      LibGL.vertex_2d center.x + Math.cos(angle) * radius, center.y + Math.sin(angle) * radius
    end

    LibGL.end
    LibGL.flush
  end

  def rectangle(rect : Rect2, fill : Bool = true)
    mode = fill ? LibGL::PrimitiveType::Quads : LibGL::PrimitiveType::LineLoop
    LibGL.begin mode
    LibGL.vertex_2d rect.position.x, rect.position.y
    LibGL.vertex_2d rect.position.x + rect.size.x, rect.position.y
    LibGL.vertex_2d rect.position.x + rect.size.x, rect.position.y + rect.size.y
    LibGL.vertex_2d rect.position.x, rect.position.y + rect.size.y
    LibGL.end
    LibGL.flush
  end

  def line(start_point : Vector2, end_point : Vector2)
    LibGL.begin LibGL::PrimitiveType::Lines
    LibGL.vertex_2d start_point.x, start_point.y
    LibGL.vertex_2d end_point.x, end_point.y
    LibGL.end
    LibGL.flush
  end
end
