# A Range#to_json the program defines runs for an Integer Range alone, so a
# program that also has a Range of Strings is refused at the def: the JSON
# generator wrote "a..c" for the String Range where CRuby calls the method.
require "json"

class Range
  def to_json(*a) = { "r" => [self.begin, self.end] }.to_json(*a)
end

puts JSON.generate(("a".."c"))
puts JSON.generate({ "k" => (1..2) })
