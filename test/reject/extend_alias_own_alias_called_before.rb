# A call that meets the module's alias before the class makes its own: refused, since only the class's own is found
module Commands
  def create(name) = [:module, name]
  alias make create
end

class Group
  extend Commands
  p make(1)
  class << self
    def create(name) = [:group, name]
    alias make create
  end
end
p Group.make(2)
