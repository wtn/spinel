# spinel: int64
# equal? on a Bignum-typed value: a value in CRuby's Fixnum range is the
# same object as its Integer, and a larger one is only itself
five = 2**64 - 2**64 + 5
big = 2**64 - 2**64 + 2**70
n = 5
p five.equal?(5), five.equal?(6), 5.equal?(five), n.equal?(five)
p big.equal?(big), big.equal?(2**64 - 2**64 + 2**70)
p five.equal?(five), five.equal?(5.0), five.equal?(nil), five.equal?("5")
x = [five, "s"][0]
p x.equal?(5), five.equal?(x), x.equal?(five)
y = [big, 1][0]
p big.equal?(y), y.equal?(big)
z = [nil, 2**70][0]
p five.equal?(z)
m = 2**64 - 2**64 + 2**61
p m.equal?(2**61), m.equal?(m * 1)
