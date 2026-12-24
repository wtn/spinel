# a $stdin that is no IO is read by its own methods
require "stringio"
$stdin = StringIO.new("s1\ns2\n")
p gets, ARGF.gets, gets
$stdin = StringIO.new("a\nb\n")
while l = gets
  p l
end
$stdin = StringIO.new("c\nd\n")
p $<.gets, $<.readlines, $<.filename, $FILENAME
class Lines
  def initialize = @lines = ["x1\n", "x2\n"]
  def gets(*) = @lines.shift
  def readlines(*) = @lines
end
$stdin = Lines.new
p gets, readlines
begin; $< = 5; rescue NameError => e; p e.message; end
def ARGF.own = 3
p ARGF.own
