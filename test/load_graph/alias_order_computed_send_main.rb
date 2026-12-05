# A send of require_relative after the file holding the alias is a way in for
# alias_order_computed_later that begins after the alias, so the alias still
# captures the first file's definition, as in CRuby.
require_relative "alias_order_computed_first"
def load_it(path) = require(path)
send(:require_relative, "alias_order_computed_later")
require_relative "alias_order_computed_later"
p Foo.new.rfc822
p Foo.new.rfc2822
