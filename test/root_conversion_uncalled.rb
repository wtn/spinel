# A to_int, to_str or to_path on Object that no call reaches.
class Object
  def to_int = 1
  def to_path = "p"
end
class Regexp; def to_str = "a"; end
[/x/, 2].each { |x| p x.to_s }
p 5
