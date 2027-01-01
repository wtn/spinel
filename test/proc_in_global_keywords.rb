# a Proc with keywords kept in a global, called from an Array, a Hash and a yield
def pass(v) = yield(v, k: "z")
def pass_hash = yield([1, 2], {q: 1})
$opt = proc { |x, k: 4| [x, k] }
$req = lambda { |x, k:| [x, k] }
$all = proc { |x, **o| [x, o] }
held = [$opt, 2]
p held[0].call([1, 2], {q: 1}), pass_hash(&$opt)
p held[0].call([1, 2], k: 1), held[0].call("s"), pass([1, 2], &$opt)
p [$req, 1][0].call([1], k: :a), pass("st", &$req), {a: $all}[:a].call(nil, z: 2), pass(1.5, &$all)
