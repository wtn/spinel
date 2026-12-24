# `def self.x` inside `class << self` is the singleton class's own method: the
# class's method of the name stays, and the body calls the inner one.
class K
  def self.dq = :outer
  def self.ok? = false
  class << self
    def self.dq(a = 1) = [:inner, a]
    def self.ok? = true
    p dq, self.dq(2)
    p send(:dq), respond_to?(:dq)
    p ok?
    [3].each { |v| p dq(v) }
    if ok? then p :yes end
    def dq_from_def = dq
  end
  p dq
end
p K.dq, K.ok?, K.dq_from_def

module M
  class << self
    def x = :module
    def self.x = :meta
    p x
  end
end
p M.x
