require "spec"
require "../src/crame"

def assert_vector2_close(actual : Crame::Vector2, expected : Crame::Vector2, delta = 1e-6)
  actual.x.should be_close expected.x, delta
  actual.y.should be_close expected.y, delta
end

def assert_rect2_close(actual : Crame::Rect2, expected : Crame::Rect2, delta = 1e-6)
  assert_vector2_close actual.position, expected.position, delta
  assert_vector2_close actual.size, expected.size, delta
end
