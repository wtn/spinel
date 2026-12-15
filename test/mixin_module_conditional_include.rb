# A module that includes another module under a run-time condition: a class
# that includes the outer module has the inner module's methods behind the
# outer module's when the condition held, and none when it did not.
module X
  def x = :x
  def y = [:xy]
end

module M
  include X if ARGV.size == 0
  def y = [:my] + (defined?(super) ? super : [])
end

class J
  include M
end
p J.new.x
p J.new.y
p J.include?(X)
p J.new.is_a?(X)

class K < J
  def x = [:k, super]
end
p K.new.x
p K.ancestors.take(4)

module Z
  def z = :z
end

module N
  include Z if ARGV.size > 5
end

class Q
  include N
end
p Q.include?(Z)
p Q.new.respond_to?(:z)
begin
  Q.new.z
rescue NoMethodError => e
  p e.name
end
