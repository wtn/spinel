# A call in a class body of an alias that a reopening of Module or Class makes
# runs the method the alias names.
class Module
  def note(name, default: nil, &blk)
    p [self, name, default, blk ? blk.call : nil]
  end
  alias cnote note
  alias_method :mnote, :note
  alias dnote cnote

  def shared(*) = :shared
  alias common shared
end

class Class
  def built(name, k: 1) = p([name, k, block_given? && yield])
  alias made built
end

def log(x)
  p x
  x
end

module M
  cnote :a
  mnote :b, default: log([2])
  dnote(:c, default: log(3)) { 1 }
end

class C
  cnote(:d) { 4 }
  if M
    mnote :e
  end
  self.cnote :f
  made 5
  made(6, k: 7) { 8 }
  X = common
  def self.go = cnote(:g)
end

class D < C
  made :h
end

p C::X
C.go
D.go
M.cnote :i
C.made 9
p C.respond_to?(:cnote), M.respond_to?(:made)

# a class method of the same name comes first
class E
  def self.cnote(name) = p([:own, name])
  cnote :j
end
class F < E
  cnote :k
end
