# An alias in a reopened Enumerable of a name a reopened Array or Hash
# defines through an alias of an alias: the call is the reopen's method.
class Array
  def foo = :arr
  alias bar foo
  alias baz bar
end
class Hash
  def hfoo = :hash
  alias hbar hfoo
  alias baz hbar
end
module Enumerable
  alias baz select
end
p [1].baz
p({a: 1}.baz)
