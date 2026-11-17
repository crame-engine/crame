struct Crame::Color
  getter r : Float64
  getter g : Float64
  getter b : Float64
  getter a : Float64

  def initialize
    @r = 0.0
    @g = 0.0
    @b = 0.0
    @a = 1.0
  end

  def initialize(@r, @g, @b, @a = 1.0)
    @r = r.clamp 0.0, 1.0
    @g = g.clamp 0.0, 1.0
    @b = b.clamp 0.0, 1.0
    @a = a.clamp 0.0, 1.0
  end

  def r=(value : Float64)
    @r = value.clamp 0.0, 1.0
  end

  def g=(value : Float64)
    @g = value.clamp 0.0, 1.0
  end

  def b=(value : Float64)
    @b = value.clamp 0.0, 1.0
  end

  def a=(value : Float64)
    @a = value.clamp 0.0, 1.0
  end

  def inverted : Color
    Color.new 1.0 - @r, 1.0 - @g, 1.0 - @b, @a
  end

  def lightened(amount : Float64) : Color
    Color.new @r + (1.0 - @r) * amount, @g + (1.0 - @g) * amount, @b + (1.0 - @b) * amount, @a
  end

  def darkened(amount : Float64) : Color
    Color.new @r * (1.0 - amount), @g * (1.0 - amount), @b * (1.0 - amount), @a
  end

  def blend(other : Color) : Color
    sa = 1.0 - other.a
    a = @a * sa + other.a
    return Color.new 0, 0, 0, 0 if a == 0

    Color.new(
      (@r * @a * sa + other.r * other.a) / a,
      (@g * @a * sa + other.g * other.a) / a,
      (@b * @a * sa + other.b * other.a) / a,
      @a
    )
  end

  def to_s(io : IO)
    io << "[" << (@r * 255).to_i << ";" << (@g * 255).to_i << ";" << (@b * 255).to_i << ";" << (@a * 255).to_i << "]"
  end
end
