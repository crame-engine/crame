struct Crame::Vector2
  property x : Float64
  property y : Float64

  def initialize(@x, @y)
  end

  def initialize
    @x = 0.0
    @y = 0.0
  end

  def dot(other : Vector2) : Float64
    @x * other.x + @y * other.y
  end

  def cross(other : Vector2) : Float64
    @x * other.y - @y * other.x
  end

  def length : Float64
    Math.sqrt @x * @x + @y * @y
  end

  def normalized : Vector2
    self / length
  end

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
