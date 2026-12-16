# A lambda a method with arguments answers takes its parameter types from
# the call made on the answer.
A = ->(s) { s.upcase }
B = ->(n) { n + 1 }
def pick(f) = f ? A : B
p pick(true).call("ab"), pick(false).call(4)

H = ->(s) { s.upcase }
def h(n) = n > 0 ? H : H
p h(1).call("arg")

def early(f)
  return A if f
  B
end
p early(true).call("cd")
p early(false).call(9)

def two(a, b) = a ? H : H
p two(1, 2).("xy")
g = pick(true)
p g.call("kl")
