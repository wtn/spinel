# Where the program gives nil a method of a MatchData's name, a call on a nil
# $~ does not raise NoMethodError.
class NilClass
  def captures = []
  def [](key) = nil
end
module Kernel
  def pre_match = ""
end

"a" =~ /z/
$~.captures
$~[0]
Regexp.last_match.captures
m = "a".match(/z/)
m.captures
m.pre_match
m[0]
puts "ran"
