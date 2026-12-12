# spinel: int64
# slice!(start, length) on a mixed Array: a length past the end clamps,
# and start + length past the 64-bit range raises ArgumentError.
def t(a, f, n)
  r = a.slice!(f, n)
  [r, a]
rescue ArgumentError => e
  [e.class, e.message]
end

x = [1, 2, 3, "x"]
p t(x.dup, 1, 9223372036854775806)
p t(x.dup, 1, 9223372036854775807)
p t(x.dup, 3, 9223372036854775805)
p t(x.dup, 4, 9223372036854775803)
p t(x.dup, 4, 9223372036854775804)
p t(x.dup, 0, 9223372036854775807)
p t(x.dup, -2, 9223372036854775806)
p t(x.dup, 1, 2)
p t(x.dup, 2, 100)
