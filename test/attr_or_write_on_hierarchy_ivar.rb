# `@ast.relation ||= v` and `&&=` where a parent class declares the reader of
# @ast and its subclasses assign objects of different classes to @ast.
class InsertStmt
  attr_accessor :relation, :count
end

class DeleteStmt
  attr_accessor :relation, :count
end

class UpdateStmt
  attr_reader :relation
  def relation=(v)
    @relation = [v]
  end
  attr_accessor :count
end

class Mgr
  attr_reader :ast
  def bump
    @ast.count ||= 0
    @ast.count += 1
  end
  def named(v) = (@ast.relation ||= v)
end

class InsertMgr < Mgr
  def initialize
    @ast = InsertStmt.new
  end

  def insert(rel)
    @ast.relation ||= rel
    @ast.relation
  end

  def keep(rel)
    @ast.relation &&= rel
  end
end

class DeleteMgr < Mgr
  def initialize
    @ast = DeleteStmt.new
  end
end

class UpdateMgr < Mgr
  def initialize
    @ast = UpdateStmt.new
  end
end

class NoMgr < Mgr
  def clear = @ast = nil
end

i = InsertMgr.new
p i.keep(:none)
p i.insert(:users), i.insert(:posts), i.keep(:tags), i.ast.relation
p DeleteMgr.new.ast.relation
d = DeleteMgr.new
p d.named("d"), d.named("e"), d.bump, d.bump
u = UpdateMgr.new
p u.named(:u), u.ast.relation, u.bump
d.ast.count = 10
p d.bump
begin
  NoMgr.new.bump
rescue NoMethodError => e
  p e.message
end

class Plain
  attr_accessor :relation
  def secret = @secret
  private
  attr_writer :secret
end

class Locked
  attr_accessor :relation
  def secret = nil
end

class Holder
  attr_reader :ast
  def sec(v) = (@ast.secret ||= v)
  def set(v) = (@ast.relation ||= v)
end

class PlainHolder < Holder
  def initialize = @ast = Plain.new
end

class LockedHolder < Holder
  def initialize = @ast = Locked.new.freeze
end

def try
  yield
rescue NoMethodError, FrozenError => e
  p [e.class, e.message.sub(/#<.*>/, "#<Locked>")]
end
try { PlainHolder.new.sec(1) }
try { LockedHolder.new.sec(1) }
try { LockedHolder.new.set(1) }
p PlainHolder.new.set(:a)
