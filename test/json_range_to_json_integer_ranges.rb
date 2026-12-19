# A Range#to_json the program defines is called for each Integer Range the
# JSON generator meets, at the top and inside an Array or a Hash.
require "json"

class Range
  def to_json(*a) = { "r" => [self.begin, self.end] }.to_json(*a)
end

puts JSON.generate((1..3))
puts JSON.generate([(1..3), { "k" => (2...4) }])
puts (1..3).to_json
