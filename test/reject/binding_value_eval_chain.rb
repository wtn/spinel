# spinel: reject-unsupported: method 'binding'
# An eval on a bare binding, written as one chain, stays refused at compile
# time: an AOT binary has no evaluator for the string.
p 1
binding.eval("1 + 1")
