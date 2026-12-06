# An option read as self.options[:k] and sent to_proc is a Symbol made at run time, as options[:k] is.
class W
  attr_reader :options
  def initialize(o) = @options = o
  def run = self.options[:k].to_proc.call("abc")
  def run2 = options[:k].to_proc.call("abc")
end
w = W.new({ k: :upcase })
p w.run2
p w.run
