# Class.new takes one superclass: a second argument is an ArgumentError, not a dropped one.
class Base; def hi = :base; end
base = Base
begin
  k = Class.new(base, 1)
  p k.new.hi
rescue ArgumentError => e
  puts "AE"
end
