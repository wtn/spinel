# `||=` and `&&=` on a constant that starts as nil or false, whose value is a String, a container or an object
class Point
  attr_reader :x
  def initialize(x) = @x = x
end

NAME = nil
NAME ||= "abc"
p NAME, NAME.upcase
NAME ||= "other"
p NAME

KEPT = nil
KEPT &&= "abc"
p KEPT

POINT = nil
POINT ||= Point.new(3)
p POINT.x
NO_POINT = nil
NO_POINT &&= Point.new(4)
p NO_POINT

TABLE = nil
TABLE ||= {}
TABLE[:k] = 5
TABLE["s"] = 6
p TABLE

COUNTS = nil
COUNTS ||= Hash.new(0)
COUNTS[:a] += 1
p COUNTS, COUNTS[:b]

LIST = false
LIST ||= []
LIST << 1 << "a"
p LIST
NO_LIST = nil
NO_LIST &&= []
p NO_LIST

module Store
  ROWS = nil
  TEXT = nil
  MIXED = nil
  MIXED ||= [1, "a"]
end
Store::ROWS ||= {}
Store::ROWS[:k] = 5
p Store::ROWS, Store::MIXED
p(Store::TEXT ||= "s#{1 + 1}")
p((Store::TEXT &&= Store::TEXT + "t"), Store::TEXT)

def early = EARLY
begin
  early
rescue NameError => e
  puts e.message
end
EARLY = nil
p early
EARLY ||= "late"
p early

class Box
  ITEM = nil
  freeze
  begin
    ITEM ||= "abc"
  rescue => e
    p e.class
  end
  p ITEM
end

FAILED = nil
begin
  FAILED ||= raise("no")
rescue => e
  p e.message
end
p FAILED
FAILED ||= "later"
p FAILED

# a value that is nil each time
def none(s) = (puts(s); nil)
NONE = nil
NONE ||= none("run")
p NONE
p((NONE ||= none("run as a value")), (NONE &&= none("not run")))
NONE &&= none("not run")
