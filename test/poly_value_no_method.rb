# `value` on a boxed receiver that has none answered nil
require "ostruct"
S = Struct.new(:value)
class Node; attr_reader :value; def initialize(v) = @value = v; end
class M; def method_missing(n, *a) = "mm #{n}"; def respond_to_missing?(n, i = false) = true; end
def pick(a) = a[ARGV.size]
t = Thread.new { 6 }
p pick([S.new(1), t]).value
p pick([Node.new(2), t]).value
p pick([OpenStruct.new(value: 3), t]).value
p pick([OpenStruct.new(x: 3), t]).value
p pick([M.new, t]).value
[nil, 1, 1.5, "s", :s, [1], {a: 1}, 1..2, true, Object.new, 2**30, 1r, Node, Time.at(0), -> {}].each do |o|
  p((pick([o, t]).value rescue $!.message.sub(/0x\h+/, "")))
end
