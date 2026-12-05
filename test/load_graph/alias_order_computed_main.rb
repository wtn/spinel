# A computed require in a method makes the files after it unplaced (it may run
# any file first). An alias that runs ahead of the method's def still reads
# the order against those files: they begin after the def, so the alias
# captures the first file's definition, as in CRuby.
require_relative "alias_order_computed_first"
def load_it(path) = require(path)
require_relative "alias_order_computed_later"
p Foo.new.rfc822
p Foo.new.rfc2822
