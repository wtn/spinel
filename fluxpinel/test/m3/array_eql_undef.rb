class UA < Array
  undef_method :eql?
end
class NA < Array
  undef_method :eql?
  def method_missing(n, *a) = n == :eql? ? :mm : super
end
begin
  p [UA[1]].eql?([UA[1]])
rescue NoMethodError => e
  puts e.class
end
begin
  p Array.instance_method(:eql?).bind_call([UA[1]], [UA[1]])
rescue NoMethodError => e
  puts e.class
end
p [NA[1]].eql?([NA[1]])
p Array.instance_method(:eql?).bind_call([NA[1]], [NA[1]])
p [[UA[1]]].eql?([[UA[1]]]) rescue puts "nested #{$!.class}"
p [1, [2, "a"]].eql?([1, [2, "a"]])
p [1, 2.0].eql?([1, 2])
p [NA[1], [NA[2]]].eql?([NA[1], [NA[2]]])
