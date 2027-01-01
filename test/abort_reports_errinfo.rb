# abort with no message writes the report of `$!` to $stderr, and nothing
# where no exception is being handled.
require "stringio"

def report
  kept = $stderr
  io = $stderr = StringIO.new
  begin
    yield
  rescue SystemExit => e
    p e.message, e.status
  end
  $stderr = kept
  puts io.string.lines.grep_v(/\A\tfrom /).map { |l| l.sub(/\A.*?:\d+:in '.*?': /, "") }
end

report { begin; raise "one"; rescue; abort; end }
report { begin; raise ArgumentError; rescue; Kernel.abort; end }
report { begin; raise "two\nlines"; rescue; Process.abort; end }
report { begin; raise "ensure"; ensure; abort; end }
report { begin; raise "done"; rescue; end; abort }
report { begin; raise "x"; rescue; abort "given"; end }
report { abort }

report do
  raise "cause"
rescue
  begin
    raise KeyError, "effect"
  rescue
    abort
  end
end

class Own < StandardError
  def message = "own message"
end
report { begin; raise Own; rescue; abort; end }
