# respond_to? on a program object keeps its answers by class and Symbol: names whose FNV hashes collide answer apart
class P
  def own = 1
end
class Q
  def own = 2
end
k = ARGV.size
o = [P.new, Q.new, 1][k]
n1 = "to_" + "s"
n2 = "zqtfli_" + "oqg"
p [o.respond_to?(n1), o.respond_to?(n2)]
q = [Q.new, P.new, 2][k]
p [q.respond_to?(n2), q.respond_to?(n1)]
r = [P.new, Q.new, 3][k]
p [r.respond_to?("zqpwpechve"), r.respond_to?("clone"), r.respond_to?("zquajvuxhd")]
p [r.respond_to?(:zqtfli_oqg), (r.zqtfli_oqg rescue $!.class)]
