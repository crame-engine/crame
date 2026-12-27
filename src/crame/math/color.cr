# A color in RGBA format.
struct Crame::Color
  # The red component.
  getter r : Float64
  # The green component.
  getter g : Float64
  # The blue component.
  getter b : Float64
  # The alpha component.
  getter a : Float64

  # Create a color with all its component (except alpha) to 0.
  def initialize
    @r = 0.0
    @g = 0.0
    @b = 0.0
    @a = 1.0
  end

  # Create a color given its component.
  def initialize(@r, @g, @b, @a = 1.0)
    @r = r.clamp 0.0, 1.0
    @g = g.clamp 0.0, 1.0
    @b = b.clamp 0.0, 1.0
    @a = a.clamp 0.0, 1.0
  end

  # Create a color given its hex value.
  def self.new(hex : UInt32)
    r = ((hex >> 24) & 0xFF) / 255
    g = ((hex >> 16) & 0xFF) / 255
    b = ((hex >> 8) & 0xFF) / 255
    a = (hex & 0xFF) / 255
    new r, g, b, a
  end

  # The red component.
  def r=(value : Float64)
    @r = value.clamp 0.0, 1.0
  end

  # The green component.
  def g=(value : Float64)
    @g = value.clamp 0.0, 1.0
  end

  # The blue component.
  def b=(value : Float64)
    @b = value.clamp 0.0, 1.0
  end

  # The alpha component.
  def a=(value : Float64)
    @a = value.clamp 0.0, 1.0
  end

  # Returns the inverted version of `self`.
  def inverted : Color
    Color.new 1.0 - @r, 1.0 - @g, 1.0 - @b, @a
  end

  # Returns the light version of `self` by a specific `amount`.
  def lightened(amount : Float64) : Color
    Color.new @r + (1.0 - @r) * amount, @g + (1.0 - @g) * amount, @b + (1.0 - @b) * amount, @a
  end

  # Returns the dark version of `self` by a specific `amount`.
  def darkened(amount : Float64) : Color
    Color.new @r * (1.0 - amount), @g * (1.0 - amount), @b * (1.0 - amount), @a
  end

  # Returns `self` blended with `other`.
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
