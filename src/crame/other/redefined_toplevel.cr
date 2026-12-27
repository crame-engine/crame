require "../math/vector2"

struct Number
  # Returns `self` converted to radians.
  def to_rad
    self * Math::PI / 180
  end

  # Returns `self` converted to degrees.
  def to_deg
    self * 180 / Math::PI
  end

  def *(other : Crame::Vector2)
    Crame::Vector2.new self * other.x, self * other.y
  end
end
