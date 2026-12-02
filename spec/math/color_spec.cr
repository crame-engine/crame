require "../spec_helper"

describe Crame::Color do
  describe ".new" do
    it "Color with RGBA values and color with hex value should be the same" do
      color1 = Crame::Color.new 0.25098, 0.376471, 1, 0.501961
      color2 = Crame::Color.new 0x4060FF80
      assert_color_close(color2, color1)
    end
  end

  describe "#inverted" do
    it "Inverted color should work as expected" do
      color = Crame::Color.new 0, 0, 1, 0.4
      assert_color_close(color.inverted, Crame::Color.new(1, 1, 0, 0.4))
    end
  end

  describe "#lightened" do
    it "Lightened color should work as expected" do
      color = Crame::Color.new 0.5, 0.2, 0.5, 0.25
      assert_color_close(color.lightened(0.2), Crame::Color.new(0.6, 0.36, 0.6, 0.25))
    end
  end

  describe "#darkened" do
    it "Darkened color should work as expected" do
      color = Crame::Color.new 0.5, 0.2, 0.5, 0.25
      assert_color_close(color.darkened(0.2), Crame::Color.new(0.4, 0.16, 0.4, 0.25))
    end
  end
end
