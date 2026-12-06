# A Range reopened with <=>, + and to_json, beside a Range of Strings: the runtime's
# dispatch of those hooks hands the method its boxed Range.
require "json"
class Range
  def <=>(other) = size <=> other.size
  def +(other) = (first..(last + other.size))
  def to_json(*a) = %({"range":"#{first}-#{last}"}).to_s
end
words = ("a".."c")
nums = (1..5)
p words.first
p [(1..5), (1..2), (1..9)].sort.map(&:last)
p [(1..5), (1..2), (1..9)].max.last
p (1..2) + (1..4)
puts JSON.generate([nums, [1, nums]])
puts nums.to_json
puts JSON.generate({ "r" => (1..3) })
