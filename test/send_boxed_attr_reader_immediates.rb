# A reader called with a splat beside immediates (cls_id 0) and nil.
class R; attr_reader :v; def initialize = (@v = 1); end
class D; def v(*a) = [:d, a]; end
z = []; one = [1]
[R.new, nil].each do |x|
  begin
    p x.v(*z)
  rescue NoMethodError
    puts "NME"
  end
end
[R.new, true, false, 0, "s", :s, 1.5].each do |x|
  begin
    p x.v(*z)
  rescue NoMethodError
    puts "NME"
  end
end
[R.new, D.new, nil].each do |x|
  begin
    p x.v(*z)
    p x.v(*one)
  rescue ArgumentError => e
    puts "AE #{e.message}"
  rescue NoMethodError
    puts "NME"
  end
end
