# spinel: reject-unsupported: the alias reading reads the order of two files
# A require of a computed path in a method, and a send of a name made at
# run time before the program's own require of a library outside the
# packages: the send may call the method, whose require may load the
# library's second file first, so the alias in that file is refused.
def go(path) = require(path)
x = gets.to_s.chomp
send(x) unless x.empty?
require_relative "computed_require_lib_alias_lib/entry"
p J.y
