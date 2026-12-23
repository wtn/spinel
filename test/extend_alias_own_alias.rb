# A class that extends a module and defines one of its methods itself, and the module's alias of the method too

module Commands
  def create(name) = [:module, name]
  alias_method :make, :create
  def both(name) = [create(name), make(name)]
end

class Group
  extend Commands
  class << self
    def create(name) = [:group, name]
    alias_method :make, :create
  end
end
p Group.create(1), Group.make(2), Group.both(3)
p Group.method(:make).call(4), Group.respond_to?(:make)

class Other
  extend Commands
  class << self
    def create(name) = [:other, name]
    def second(name) = [:second, name]
    alias make second
  end
end
p Other.create(1), Other.make(2)

class Late
  class << self
    def create(name) = [:late, name]
    alias make create
  end
  extend Commands
end
p Late.both(1)

class Sub < Group
  class << self
    def create(name) = super << :sub
  end
end
p Sub.create(1), Sub.make(2), Sub.both(3)

module Base
  def self.included(base) = base.extend(Commands)
end
class Hooked
  include Base
  class << self
    def create(name) = [:hooked, name]
    alias_method :make, :create

    protected :make
  end
  def self.run = make(5)
end
p Hooked.run
begin
  Hooked.make(6)
rescue NoMethodError => e
  puts e.message
end

class Plain
  extend Commands
end
p Plain.both(1)
