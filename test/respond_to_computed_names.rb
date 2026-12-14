# respond_to? over computed names that no Symbol exists for answers false, and a name made by define_method answers true
class P
  def own = 1
  define_method("dyn_0") { 0 }
  define_method(:dyn_1) { 1 }
end
o = [P.new, [1], {a: 1}][ARGV.size]
n = 0
20_000.times { |i| n += 1 if o.respond_to?("nm_#{i}") }
p [n, o.respond_to?("own"), o.respond_to?("dyn_1"), o.respond_to?("dyn_" + "7"), o.respond_to?("select")]
q = [P.new, 1][ARGV.size]
p ["dyn_0", "dyn_1", "dyn_3", "o" + "wn"].map { |s| q.respond_to?(s) }
