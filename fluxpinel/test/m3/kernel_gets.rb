# gets, readline and readlines with no receiver read the files of ARGV, and then $stdin.
require "stringio"

A = "/tmp/fx_kernel_gets_a_#{$$}"
B = "/tmp/fx_kernel_gets_b_#{$$}"
File.write(A, "a1\na2\na3\n")
File.write(B, "b1\n\nb3")

def t
  p yield
rescue ArgumentError, TypeError, EOFError, NoMethodError, SystemCallError => e
  puts "#{e.class}: #{e.message}"
end

ARGV.replace([A, B])
t { [gets, $_, $., $FILENAME == A, ARGV.size] }
t { [gets(chomp: true), $_] }
t { [readline, ARGF.lineno] }
t { [gets, $FILENAME == B, ARGV] }
t { [gets, $_, gets, gets, $_, gets] }
t { readline }
t { $_ }

ARGV.replace([A, B])
t { readlines }
ARGV.replace([A, B])
t { readlines(chomp: true) }
ARGV.replace([A, B])
t { [gets("2"), gets(nil, 2), gets(1), gets(0), gets(nil), gets(""), gets(nil)] }
ARGV.replace([A])
t { readlines("a", 2) }
t { readlines(0) }
t { gets(1, 2, 3) }
t { gets(:a) }

# $stdin, read again after its end
$stdin = File.open(A)
readlines
$stdin = File.open(A)
t { [gets, $stdin.gets, gets, gets, $_] }
$stdin = File.open(B)
t { [gets, readlines] }
$stdin = StringIO.new("s1\ns2\ns3\ns4")
t { [gets, $_, gets(1), gets(chomp: true), readline, readlines, gets] }
$stdin = StringIO.new("one\n\ntwo\n")
t { [gets(""), ARGF.read, ARGF.eof?] }
n = 0
$stdin = StringIO.new("x\ny\n")
while (line = gets)
  n += 1
  puts "#{n} #{line.chomp}"
end

# the separator $/, and print with no argument, which writes $_
$stdin = StringIO.new("1,2,3")
$/ = ","
t { [gets, gets(chomp: true), gets] }
ARGV.replace([A])
$/ = nil
t { [gets, $_] }
$/ = "\n"
ARGV.replace([A])
print while gets

# private in Kernel, and a function of Kernel
$stdin = StringIO.new("1\n2\n3\n4\n5\n6\n7\n")
t { [respond_to?(:gets), respond_to?(:gets, true), Kernel.respond_to?(:gets), defined?(gets)] }
t { [Kernel.gets, send(:gets), method(:gets).call, [1].map { gets }] }
t { Object.new.gets }
t { 1.readline }
t { Thread.new { gets }.value }
class Reader
  def read_one = gets
  def own = self.readline
end
t { [Reader.new.read_one, Reader.new.own, gets] }
class Own
  def gets = "own"
  def call = gets
end
t { Own.new.call }

ARGV.replace(["/nonexistent/file"])
t { gets }
def gets(*) = "mine"
t { gets }

# a program's own in Kernel takes the place of the builtin one, and its alias reads ARGF
$stdin = StringIO.new("1\n2\n3\n4\n")
module Kernel
  alias first_readline readline
  def readline(*a) = [:own, first_readline(*a)]
  def readlines(*) = [:own, super]
end
t { readline }
t { readlines }
def ARGF.readline(*) = [:argf, super]
t { readline }
File.delete(A, B)
