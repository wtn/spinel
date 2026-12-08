# A `...` forwarder into a send takes the keywords and the block its
# callers pass, also where a caller passes them through a `...` of its own
# (followed eight methods up).

class P
  def target(name, x = nil, k: 0, &blk) = [name, x, k, blk ? blk.call : :noblk]
  def fwd(name, ...) = __send__(:target, name, ...)
  def go(name, ...) = fwd(name, ...)
end

o = P.new
p o.go(:a, 1, k: 2) { :blk }
p o.go(:b, 1)
p o.go(:c) { :only }
p o.fwd(:d, 3)

class Deep
  def target(name, x = nil, k: 0, &blk) = [name, x, k, blk ? blk.call : :noblk]
  def f0(name, ...) = public_send(:target, name, ...)
  def f1(name, ...) = f0(name, ...)
  def f2(name, ...) = f1(name, ...)
  def f3(name, ...) = f2(name, ...)
  def f4(name, ...) = f3(name, ...)
  def f5(name, ...) = f4(name, ...)
  def f6(name, ...) = f5(name, ...)
  def f7(name, ...) = f6(name, ...)
  def f8(name, ...) = f7(name, ...)
end

p Deep.new.f8(:e, 1, k: 2) { :deep }
p Deep.new.f8(:f)
