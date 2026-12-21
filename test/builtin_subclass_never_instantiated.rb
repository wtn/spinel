# A String or Array subclass that the program never instantiates, beside
# plain calls of the same methods, builds and runs

class Buf < String
  def lstrip(...)
    to_str.lstrip(...)
  end

  def lstrip!(...)
    @unsafe = true
    super
  end
end

class List < Array
  def push(*items)
    super
  end
end

s = +"  x"
s.lstrip!
p s
a = [1]
a.push(2)
p a
