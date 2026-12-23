# A module prepended to the class side, over the class's own alias: refused, since its super does not find the alias
module Commands
  def create(name) = [:module, name]
  alias make create
end

module Front
  def make(name) = super << :front
end

class Group
  extend Commands
  class << self
    def create(name) = [:group, name]
    alias make create
    prepend Front
  end
end
p Group.make(1)
