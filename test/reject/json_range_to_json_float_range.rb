# The same refusal for a Range of Floats held in a Hash.
require "json"

class Range
  def to_json(*a) = "R"
end

puts JSON.generate({ "k" => (1.0..2.0) })
