# a "-" in ARGV with a $stdin that is no IO raises, once
require "stringio"
$stdin = StringIO.new("s1\n")
ARGV.replace(["-"])
2.times do
  p gets
rescue IOError => e
  p e.message
end
