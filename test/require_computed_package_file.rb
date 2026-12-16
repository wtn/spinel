# A require of a computed path that names a file of a package before the
# package's own require loads it raises LoadError: the program runs the
# package's files in the order its requires run them. After the package
# is loaded, the same require returns false.
def go(path) = require(path)
begin
  go(["date", "datetime"].join("/"))
rescue LoadError => e
  p e.class
end
require "date"
p Date.new(2001, 2, 3).to_s
