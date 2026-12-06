# `class Base < B` over a Base that is A raises "superclass mismatch" in CRuby; the program builds from `base` after it.
class A; def hi = :a; end
class B; end
Base = A
base = Base
begin
  class Base < B; end
rescue TypeError => e
  puts e.message
end
p Class.new(base).new.hi
