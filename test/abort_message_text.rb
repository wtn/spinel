# abort with an empty message raises a SystemExit whose message is empty, and
# the text on the standard error gets a newline only when it ends without one.
def message
  yield
rescue SystemExit => e
  p e.message, e.status
end

message { abort "" }
message { abort }
message { abort "x" }
message { abort "line\n" }
message { abort "a\0b" }
message { abort String.new("") }
message { Process.abort "" }
message { Kernel.abort "" }

class Text
  def to_str = ""
end
message { abort Text.new }

at_exit { p $!.message, $!.status }
abort ""
