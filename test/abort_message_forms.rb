# abort's message and its write to the standard stderr, and Process.exit,
# exit! and abort beside Kernel's
def r
  yield
rescue SystemExit => e
  p [e.message, e.status]
rescue ArgumentError => e
  p e
end

def written
  rd, wr = IO.pipe
  pid = fork do
    rd.close
    STDERR.reopen(wr)
    yield
  end
  wr.close
  p rd.read
  Process.wait(pid)
end

written { abort "two\n" }
written { abort "one" }
written { abort "" }
written { abort "n\0ul" }
written { Process.abort "pa\n" }

r { abort "" }
r { abort "n\0ul" }
r { abort "a", "b" }
r { exit 1, 2 }
r { exit! 1, 2 }
r { Kernel.abort "ka" }
r { Process.abort "pa" }
r { Process.abort }
r { Process.exit(3) }
r { ::Process.exit(false) }

class Own
  def exit(*) = puts("own exit")
  def abort(*) = puts("own abort")

  def run
    Process.abort("from a class")
  rescue SystemExit => e
    p e.message
  end

  def status
    Process.exit(4)
  rescue SystemExit => e
    p e.status
  end
end
Own.new.run
Own.new.status
Own.new.abort("x")

at_exit { puts "not run by exit!" }
$stdout.flush
Process.exit!(0)

# a splat to Process.abort and Process.exit
begin; Process.abort(*["p"]); rescue SystemExit => e; p e.message; end
begin; Process.exit(*[1, 2]); rescue ArgumentError => e; p e.message; end
begin; Process.exit(*[3]); rescue SystemExit => e; p e.status; end

# exit! with no argument fails
$stdout.flush
[-> { exit! }, -> { Process.exit! }].each do |f|
  pid = fork { f.call }
  p Process.wait2(pid)[1].exitstatus
end

# an empty double splat adds no argument
h = {}
begin; abort("mm", **h); rescue SystemExit => e; p e.message; end
begin; Process.exit(4, **h); rescue SystemExit => e; p e.status; end

# the lowering stands beside the other functions of Process
p Process.pid > 0
begin; Process.exit(5); rescue SystemExit => e; p e.status; end
