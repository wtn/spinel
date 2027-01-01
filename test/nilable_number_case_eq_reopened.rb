# Integer#=== and Float#=== are the builtin's beside a == of the program, for
# a number that may be nil too.
class Integer
  def ==(other) = other.nil?
end
class Float
  def ==(other) = other.nil?
end

[2, 9].each do |limit|
  z = [3, 4].find { |v| v > limit }
  f = [3.0, 4.5].find { |v| v > limit }
  p [z === 3, 3 === z, z === 3.0, 3.0 === z, f === 3, 3 === f, z === f, f === z, z === nil]
  p [[3, 4].grep(z), [3, 4].grep(f), (case 3 when z then 1 else 2 end), (case z when f then 1 else 2 end)]
  p [z == 3, z == nil, f == 3.0]
end
