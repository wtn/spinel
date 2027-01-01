# K's inherited hook runs for each class K.new(:a) makes
class Opts < Struct
  def self.inherited(k)
    super
    puts "inherited"
  end
end
x = Opts.new(:z)
p x.new(5).z
y = Opts.new(:q) { def yo = q + 1 }
p y.new(5).yo
def mk = Opts.new(:r)
puts "before the call"
p mk.new(6).r
p [1].map { Opts.new(:z) }.first.new(2).z
