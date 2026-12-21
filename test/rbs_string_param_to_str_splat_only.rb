# The only conversion is the splat call's: #to_str of TS is reachable through it alone.
class TS
  def to_str = "ts"
end

#: (Integer, String) -> String
def join(x, s) = "<" + s + ">"

puts join(*[1], TS.new)
