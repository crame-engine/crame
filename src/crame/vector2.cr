# A two-dimensional vector.
struct Crame::Vector2
  # The x coordinate.
  property x : Float64
  # The y coordinate.
  property y : Float64

  # Creates a vector given its x and y coordinates.
  def initialize(@x, @y)
  end

  # Creates a vector of coordinate 0.
  def initialize
    @x = 0.0
    @y = 0.0
  end

  # Returns the dot product of `self` with `other`.
  #
  # NOTE: `a.dot b` is equivalent to `b.dot a`.
  def dot(other : Vector2) : Float64
    @x * other.x + @y * other.y
  end


  # Returns the cross product of `self` with `other`.
  #
  # NOTE: Normally this is mathematically not defined when using two-dimensional
  # vectors. When we do the operation only on the x and y coordinates, the only
  # result represent the z coordinate. Hence why this method returns a `Float64`.
  def cross(other : Vector2) : Float64
    @x * other.y - @y * other.x
  end

  # Returns the magnitude of `self`.
  def length : Float64
    Math.sqrt @x * @x + @y * @y
  end

  # Returns a normalized version of `self` (its magnitude equal to 1).
  def normalized : Vector2
    self / length
  end

  # Returns `true` if `self` is normalized, `false` otherwise.
  def normalized? : Bool
    length == 1
  end

  def - : Vector2
    Vector2.new -@x, -@y
  end

  def +(other : Vector2) : Vector2
    Vector2.new @x + other.x, @y + other.y
  end

  def -(other : Vector2) : Vector2
    Vector2.new @x - other.x, @y - other.y
  end

  def *(other : Number) : Vector2
    Vector2.new @x * other, @y * other
  end

  def /(other : Number) : Vector2
    Vector2.new @x / other, @y / other
  end

  def //(other : Number) : Vector2
    Vector2.new @x // other, @y // other
  end

  def ==(other : Vector2) : Bool
    @x == other.x && @y == other.y
  end

  def !=(other : Vector2) : Bool
    @x != other.x || @y != other.y
  end

  def to_s(io : IO)
    io << "(" << (@x.integer? ? @x.to_i : @x) << ";" << (@y.integer? ? @y.to_i : @y) << ")"
  end
end
