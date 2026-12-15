# spinel: not-cruby -- a compile-time refusal
# A String return seed boxed for a subclass value refuses an Integer
# returned from it, with or without --strict-rbs, as the typed slot does.
class BS < String; end

#: (bool) -> String
def give(sub) = sub ? BS.new("x") : 5

p give(true)
