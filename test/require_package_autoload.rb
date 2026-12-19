# A package required from files autoloads in a module body load, in a
# program with a require of a computed path in a method and a send of a
# name read at run time before the library's require: the send may call
# the method first, so the parse and the load model place none of the
# files. The package's own files keep the order its entry's requires run
# them in, so the alias in DateTime's singleton class reads Date's methods.
def go(path) = require(path)
x = gets.to_s.chomp
send(x) unless x.empty?
$LOAD_PATH.unshift(File.join(__dir__, "require_package_autoload"))
require "mylib"
p MyLib::Util.day
p MyLib::Other.year
p DateTime.rfc822("Sat, 3 Feb 2001 04:05:06 +0700").to_s
p DateTime.method(:rfc822).owner
