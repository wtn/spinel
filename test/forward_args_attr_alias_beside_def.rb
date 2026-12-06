# A `...` forwarder that hands its arguments to a method of the program
# (fan) and to a name the program declares with attr_accessor or alias
# (formatter, log). The attr reader takes the values the call passes (none),
# the alias takes its original's parameters, and the block reaches both.
class Sink
  attr_accessor :formatter, :lines
  def initialize = (@lines = [])
  def add(severity, message = nil, progname = nil, &block)
    @lines << [severity, block ? block.call : message, progname]
    @lines.size
  end
  alias log add
  def info(message = nil, &block) = add(1, message, nil, &block)
end

class Fan
  def initialize(*sinks)
    @sinks = []
    @sinks.concat(sinks)
  end

  def formatter(...)
    return fan(:formatter, ...) if block_given? && @sinks.size > 1
    @sinks[0].formatter(...)
  end

  def log(...)
    return fan(:log, ...) if block_given? && @sinks.size > 1
    r = @sinks[0].log(...)
    1.upto(@sinks.size - 1) { |i| @sinks[i].log(...) }
    r
  end

  def info(...)
    return fan(:info, ...) if block_given? && @sinks.size > 1
    @sinks[0].info(...)
  end

  private

  def fan(name, *args, **kwargs)
    v = nil
    @sinks.map { |s| s.send(name, *args, **kwargs) { v ||= yield } }.first
  end
end

a = Sink.new
b = Sink.new
f = Fan.new(a, b)
p f.formatter
a.formatter = :fmt
p f.formatter
p f.log(2, "warn", "prog")
p f.log(3) { "from block" }
p f.info("hi")
p f.info { "lazy" }
p a.lines
p b.lines
begin
  f.formatter(1)
rescue ArgumentError => e
  p e.message
end
