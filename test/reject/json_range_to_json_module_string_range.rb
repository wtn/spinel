# The same refusal for a #to_json a module gives Range.
require "json"

module RangeJson
  def to_json(*a) = "RJ"
end

class Range
  include RangeJson
end

puts JSON.generate(("a".."b"))
