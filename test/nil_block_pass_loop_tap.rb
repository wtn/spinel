# A block-pass of a local whose value is always nil is no block: loop answers
# its Enumerator, and tap, which needs a block, raises LocalJumpError.
pr = nil
e = loop(&pr)
p e.class
x = 5
begin
  x.tap(&pr)
rescue LocalJumpError => err
  p err.class, err.message
end
begin
  1.tap(&pr)
rescue LocalJumpError => err
  p err.class, err.message
end
p 7.tap { |v| v + 1 }
n = 0
loop do
  n += 1
  break if n == 3
end
p n

# the reason of the raise is a yield's without a block
begin
  x.tap(&pr)
rescue LocalJumpError => err
  p err.reason
end
