# spinel: not-cruby -- a compile-time refusal
# A String parameter seed boxed for a subclass value refuses an Integer
# passed to it under --strict-rbs, as the typed slot does.
class BS < String; end

#: (String) -> String
def take_string(s) = s.class.to_s

p take_string(BS.new("x"))
p take_string(5)
