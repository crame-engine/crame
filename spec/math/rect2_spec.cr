require "../spec_helper"

describe Crame::Rect2 do
  describe ".new" do
    it "Rectangle with numbers and rectangle with vector should be the same" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new Crame::Vector2.new(0, 100), Crame::Vector2.new(1280, 720)
      rect1.should eq rect2
    end

    it "Passing a negative size should return an error" do
      expect_raises ArgumentError do
        Crame::Rect2.new 0, 100, 1280, -720
      end
    end
  end

  describe "#size=" do
    it "Setting a negative size should return an error" do
      expect_raises ArgumentError do
        rect = Crame::Rect2.new 0, 100, 1280, 720
        rect.size = Crame::Vector2.new -1280, 720
      end
    end
  end

  describe "#area" do
    it "Area of a rectangle should work as expected" do
      Crame::Rect2.new(0, 100, 1280, 720).area.should be_close 921600, 1
    end

    it "Area of a rectangle should work as expected" do
      Crame::Rect2.new(0, 100, 0, 720).area.should eq 0
    end
  end

  describe "#center" do
    it "Center of a rectangle should work as expected" do
      assert_vector2_close(Crame::Rect2.new(0, 100, 1280, 720).center, Crame::Vector2.new(640, 460))
    end

    it "Center of a rectangle should work as expected" do
      assert_vector2_close(Crame::Rect2.new(0, 100, 1281, 721).center, Crame::Vector2.new(640.5, 460.5))
    end
  end

  describe "#intersects?" do
    it "Checking intersection between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new 0, 300, 100, 100
      rect1.intersects?(rect2).should be_true
    end

    it "Checking intersection between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new 1200, 700, 100, 100
      rect1.intersects?(rect2).should be_true
    end

    it "Checking intersection between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new -4000, -4000, 100, 100
      rect1.intersects?(rect2).should be_false
    end
  end

  describe "#intersection" do
    it "Intersection between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new 0, 300, 100, 100
      assert_rect2_close(rect1.intersection(rect2), Crame::Rect2.new(0, 300, 100, 100))
    end

    it "Intersection between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new 1200, 700, 100, 100
      assert_rect2_close(rect1.intersection(rect2), Crame::Rect2.new(1200, 700, 80, 100))
    end

    it "Intersection between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new -4000, -4000, 100, 100
      assert_rect2_close(rect1.intersection(rect2), Crame::Rect2.new)
    end
  end

  describe "#union" do
    it "Union between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new 0, 300, 100, 100
      assert_rect2_close(rect1.union(rect2), Crame::Rect2.new(0, 100, 1280, 720))
    end

    it "Union between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new 1200, 700, 100, 100
      assert_rect2_close(rect1.union(rect2), Crame::Rect2.new(0, 100, 1300, 720))
    end

    it "Union between two rectangles should work as expected" do
      rect1 = Crame::Rect2.new 0, 100, 1280, 720
      rect2 = Crame::Rect2.new -4000, -4000, 100, 100
      assert_rect2_close(rect1.union(rect2), Crame::Rect2.new(-4000, -4000, 5280, 4820))
    end
  end
end
