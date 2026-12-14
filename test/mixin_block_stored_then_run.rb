# A method that stores its block and then runs it, or a block that
# redefines the method it is passed to before an include, still runs the
# include: the included module's hook fires for the class.
module M
  def self.included(base) = (puts "M into #{base}")
end

class Stored
  def self.run(&b)
    @blk = b
    @blk.call
  end
  run { include M }
end

class Redefined
  def self.run = yield
  run do
    def self.run(&b) = (@blk = b)
    include M
  end
end
