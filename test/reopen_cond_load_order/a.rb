require_relative "c"
p [:in_a_before, 1.stamp, 1.5.ftag, Foo.new.stamp]
class Integer
  def stamp = :a
  def stamp_t = :ta
end
class Float
  def ftag = :fa
end
class Foo
  def stamp = :ua
end
p [:in_a_after, 1.stamp, 1.stamp_t, 1.5.ftag, Foo.new.stamp]
