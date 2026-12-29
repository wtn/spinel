# An object with #to_str in a String parameter of a splat call converts, as the call without a splat does.
class TS
  def to_str = "ts"
end

class NoStr
end

#: (Integer, String) -> String
def join(x, s) = "<" + s + ">"

#: (*Integer, String) -> String
def tail(*a, s) = "<" + s + ">"

p join(1, TS.new)
p join(*[1], TS.new)
p join(*[1, TS.new])
p tail(*[1], TS.new)
begin
  join(*[1], NoStr.new)
rescue TypeError => e
  puts e.class
end
