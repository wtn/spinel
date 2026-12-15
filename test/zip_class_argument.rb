# A Class or Module value as an argument of zip is CRuby's TypeError. The
# program below reaches that zip through a send by a computed name, where
# the C build stopped.
class Host; end
module Plugin
  def self.hi(x = nil) = :hi
end

[Host, Plugin].each do |klass|
  begin
    p [1, 2].zip(klass)
  rescue TypeError => e
    puts e.message
  end
end
begin
  p [1, 2].zip([3], Host)
rescue TypeError => e
  puts e.message
end

nm = [:hi, :equal?].first
t = [Plugin, Host].first
p t.send(nm, Host)
p t.public_send(nm, Plugin)

arr = [[5, 6], Plugin].first
zn = [:zip, :hi].first
begin
  p arr.send(zn, Host)
rescue TypeError => e
  puts e.message
end
p arr.send(zn, [7, 8])

# a module with an instance each that no class value extends
module Counter
  def each
    yield 3
  end
end
class Plain; end
begin
  p [1, 2].zip(Plain)
rescue TypeError => e
  puts e.message
end
