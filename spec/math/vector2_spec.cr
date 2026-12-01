require "../spec_helper"

describe Crame::Vector2 do
  describe ".new" do
    it "Vector with no argument is same to vector with arguments set to 0" do
      Crame::Vector2.new.should eq Crame::Vector2.new(0, 0)
    end
  end

  describe "#dot" do
    it "Dot product of perpendicular vectors should be 0" do
      Crame::Vector2.new(1, 0).dot(Crame::Vector2.new 0, 1).should eq 0
    end

    it "Dot product of the same unit vector should be 1" do
      Crame::Vector2.new(1, 0).dot(Crame::Vector2.new 1, 0).should eq 1
    end

    it "Dot product should work as expected" do
      vector1 = Crame::Vector2.new 3.5, 8.5
      vector2 = Crame::Vector2.new 5.2, 4.6
      vector1.dot(vector2).should be_close 57.3, 1e-1
    end

    it "Dot product should be commutative" do
      vector1 = Crame::Vector2.new 3.5, 8.5
      vector2 = Crame::Vector2.new 5.2, 4.6
      vector1.dot(vector2).should eq vector2.dot(vector1)
    end
  end

  describe "#cross" do
    it "Counter-clockwise cross product of perpendicular unit vectors should be 1" do
      Crame::Vector2.new(1, 0).cross(Crame::Vector2.new 0, 1).should eq 1
    end

    it "Clockwise cross product of perpendicular unit vectors should be -1" do
      Crame::Vector2.new(0, 1).cross(Crame::Vector2.new 1, 0).should eq -1
    end

    it "Cross product should work as expected" do
      Crame::Vector2.new(3.5, 8.5).cross(Crame::Vector2.new 5.2, 4.6).should be_close -28.1, 1e-1
    end
  end

  describe "#length" do
    it "Length should work as expected" do
      vector = Crame::Vector2.new 1, 1
      vector.length.should eq Math.sqrt 2
    end

    it "Length should work as expected" do
      vector = Crame::Vector2.new 20, 30
      vector.length.should eq 36.05551275463989293119
    end

    it "Squared length should work as expected" do
      vector = Crame::Vector2.new 1, 1
      (vector.length ** 2).should be_close 2, 1
    end
  end

  describe "#normalized" do
    it "Normalizing a unit vector should return the same vector" do
      Crame::Vector2.new(1, 0).normalized.should eq Crame::Vector2.new(1, 0)
    end

    it "Normalizing a vector should work as expected" do
      assert_vector2_close Crame::Vector2.new(1, 1).normalized, Crame::Vector2.new(Math.sqrt(1 / 2), Math.sqrt(1 / 2))
    end
  end

  describe "#normalized?" do
    it "Normalized vector should return true" do
      Crame::Vector2.new(1, 0).normalized?.should be_true
    end

    it "Not normalized vector should return false" do
      Crame::Vector2.new(1, 1).normalized?.should be_false
    end
  end

  describe "#-" do
    it "Opposite vector should work as expected" do
      assert_vector2_close(-Crame::Vector2.new(2.3, 4.9), Crame::Vector2.new(-2.3, -4.9))
    end

    it "Opposite vector should work as expected" do
      assert_vector2_close(-Crame::Vector2.new(1.2, 3.4), Crame::Vector2.new(-1.2, -3.4))
    end
  end

  describe "#+" do
    it "Summing vectors should work as expected" do
      vector1 = Crame::Vector2.new 2.3, 4.9
      vector2 = Crame::Vector2.new 1.2, 3.4
      assert_vector2_close(vector1 + vector2, Crame::Vector2.new(3.5, 8.3))
    end

    it "Summing vectors should work as expected" do
      vector1 = Crame::Vector2.new 0.75, 1.5
      vector2 = Crame::Vector2.new 0.5, 0.125
      assert_vector2_close(vector1 + vector2, Crame::Vector2.new(1.25, 1.625))
    end

    it "Summing vectors should work as expected" do
      vector1 = Crame::Vector2.new 4, 5
      vector2 = Crame::Vector2.new 1, 2
      assert_vector2_close(vector1 + vector2, Crame::Vector2.new(5, 7))
    end
  end

  describe "#-" do
    it "Subtracting vectors should work as expected" do
      vector1 = Crame::Vector2.new 2.3, 4.9
      vector2 = Crame::Vector2.new 1.2, 3.4
      assert_vector2_close(vector1 - vector2, Crame::Vector2.new(1.1, 1.5))
    end

    it "Subtracting vectors should work as expected" do
      vector1 = Crame::Vector2.new 0.75, 1.5
      vector2 = Crame::Vector2.new 0.5, 0.125
      assert_vector2_close(vector1 - vector2, Crame::Vector2.new(0.25, 1.375))
    end

    it "Subtracting vectors should work as expected" do
      vector1 = Crame::Vector2.new 4, 5
      vector2 = Crame::Vector2.new 1, 2
      assert_vector2_close(vector1 - vector2, Crame::Vector2.new(3, 3))
    end
  end

  describe "#*" do
    it "Multiplying a vector with a number should work as expected" do
      vector = Crame::Vector2.new 2.3, 4.9
      assert_vector2_close(vector * 2, Crame::Vector2.new(4.6, 9.8))
    end

    it "Multiplying a vector with a number should work as expected" do
      vector = Crame::Vector2.new 0.75, 1.5
      assert_vector2_close(vector * 2, Crame::Vector2.new(1.5, 3))
    end

    it "Multiplying a vector with a number should work as expected" do
      vector = Crame::Vector2.new 4, 5
      assert_vector2_close(vector * 2, Crame::Vector2.new(8, 10))
    end
  end

  describe "#/" do
    it "Dividing a vector with a number should work as expected" do
      vector = Crame::Vector2.new 2.3, 4.9
      assert_vector2_close(vector / 2, Crame::Vector2.new(1.15, 2.45))
    end

    it "Dividing a vector with a number should work as expected" do
      vector = Crame::Vector2.new 0.75, 1.5
      assert_vector2_close(vector / 2, Crame::Vector2.new(0.375, 0.75))
    end

    it "Dividing a vector with a number should work as expected" do
      vector = Crame::Vector2.new 4, 5
      assert_vector2_close(vector / 2, Crame::Vector2.new(2, 2.5))
    end
  end
end
