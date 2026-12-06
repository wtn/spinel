# A value that overrides is_a? is not asked is_a?(Symbol) before its own to_proc runs.
class Weird
  def is_a?(k) = raise("no is_a?")
  def to_proc = proc { |x| x.to_s * 2 }
end
class W
  attr_reader :options
  def initialize(o) = @options = o
  def run = options[:k].to_proc.call("ab")
end
p W.new({ k: Weird.new }).run
p W.new({ k: :upcase }).run
