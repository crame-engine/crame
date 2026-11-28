require "./vector2"

struct Crame::Rect2
  property position : Vector2
  property size : Vector2

  def initialize(@position, @size)
    raise ArgumentError.new("size vector must be positive") if @size.x < 0 || @size.y < 0
  end

  def initialize
    @position = Vector2.new
    @size = Vector2.new
  end

  def initialize(x : Float64, y : Float64, w : Float64, h : Float64)
    raise ArgumentError.new("size vector must be positive") if w < 0 || h < 0

    @position = Vector2.new x, y
    @size = Vector2.new w, h
  end

  def size=(size : Vector2)
    raise ArgumentError.new("size vector must be positive") if size.x < 0 || size.y < 0

    previous_def
  end

  def area : Float64
    @size.x * @size.y
  end

  def center : Vector2
    @position + @size / 2
  end

  def intersects?(other : Rect2, borders : Bool = false) : Bool
    if borders
      return false if @position.x > (other.position.x + other.size.x)
      return false if (@position.x + @size.x) < other.position.x
      return false if @position.y > (other.position.y + other.size.y)
      return false if (@position.y + @size.y) < other.position.y
    else
      return false if @position.x >= (other.position.x + other.size.x)
      return false if (@position.x + @size.x) <= other.position.x
      return false if @position.y >= (other.position.y + other.size.y)
      return false if (@position.y + @size.y) <= other.position.y
    end

    true
  end

  def intersection(other : Rect2) : Rect2
    return Rect2.new if !intersects? other

    p = Vector2.new(
      Math.max(@position.x, other.position.x),
      Math.max(@position.y, other.position.y)
    )
    s = Vector2.new(
      Math.min(@position.x + @size.x, other.position.x + other.size.x) - p.x,
      Math.min(@position.y + @size.y, other.position.y + other.size.y) - p.y
    )
    Rect2.new p, s
  end

  def union(other : Rect2) : Rect2
    p = Vector2.new(
      Math.min(@position.x, other.position.x),
      Math.min(@position.y, other.position.y)
    )
    s = Vector2.new(
      Math.max(@position.x + @size.x, other.position.x + other.size.x),
      Math.max(@position.y + @size.y, other.position.y + other.size.y)
    )
    s -= p
    Rect2.new p, s
  end

  def to_s(io : IO)
    io << @position << " - " << @size
  end
end
