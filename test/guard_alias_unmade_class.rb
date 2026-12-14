class Maker
  def initialize(name) = Table.public_send(name, :regular_update)
end

class Table < Hash
  alias_method :regular_update, :update unless method_defined?(:regular_update)

  def update(*others)
    others.each { |other| regular_update(other) }
    self
  end
end

t = Table.new.update({ a: 1 }, { b: 2 })
p t
p t.respond_to?(:regular_update)
