# A method the program defines in Range runs with the Range as self. On a
# Range of Strings it is not Array's method of the same name that runs:
# CRuby prints [:rng, 1], not Array#to_proc's [:arr, 1].
class Array
  def to_proc = proc { |x| [:arr, x] }
end
class Range
  def to_proc = proc { |x| [:rng, x] }
end
p (1..3).to_proc.call(1)
p ("a".."c").to_proc.call(1)
