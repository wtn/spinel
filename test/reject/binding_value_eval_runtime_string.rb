# spinel: reject-unsupported: eval of a runtime string is not supported
# A Binding is a value, and an eval of a string known only at run time in
# it stays refused: an AOT binary has no evaluator to run the string in.
b = binding
eval(gets.to_s, b, "(input)")
