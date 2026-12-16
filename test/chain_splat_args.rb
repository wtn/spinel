def c(*e) = [1].chain(*e)
p c.to_a
p c([2], [3]).to_a
ops = [[2], [3]]
p [1].chain(*ops).to_a
p [1].chain(*ops).class
p [1].chain(*ops).size
p [1, 2].chain([3], *[[4]]).to_a
p [1].chain(*ops, 6..7).to_a
p (1..2).chain(*ops).to_a
p({a: 1}.chain(*ops).to_a)
holder = [[7, 8]]
p holder[0].chain(*ops).map { |v| v + 1 }
p [1].chain(*[]).to_a
p [1].each.chain(*ops).to_a
