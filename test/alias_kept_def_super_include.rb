# An alias keeps a def that the class or module replaces later, and the kept
# def's super runs the included module's method of the def's own name.
module I
  def go(*a) = [:i, a]
  def label = "i"
end

class K
  include I
  def go(*a) = [:old, super]
  alias keep go
  def go(*) = [:new, super]
  def label = "old #{super}"
  alias_method :kept_label, :label
  def label = "new"
end
p K.new.keep(7), K.new.go(8), K.new.kept_label, K.new.label

class Parent
  def go(*) = :parent
end

class Child < Parent
  include I
  def go(*a) = [:old, super]
  alias keep go
  def go(*) = [:new, keep(1)]
end
p Child.new.keep, Child.new.go

# the alias and both defs in a module
module M
  include I
  def go(*a) = [:m_old, super]
  alias keep go
  def go(*) = [:m_new, super]
end

class User
  include M
end

class Override
  include M
  def go(*) = [:own, super]
end
p User.new.keep(2), User.new.go(3), Override.new.keep(4), Override.new.go(5)
