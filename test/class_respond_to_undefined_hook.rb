# respond_to? with a run-time name, on a class that undefines a private hook or a public method of Class.
class U; end
class << U; undef_method :inherited; undef_method :define_method; end
class V; class << self; undef_method :method_added; undef_method :instance_methods; end; end
class W < V; end
def u(k, n, a) = k.respond_to?(n, a)
us = [:inherited, :define_method, :method_added, :instance_methods]
p U.respond_to?(us[ARGV.size], true), U.respond_to?(us[ARGV.size])
[U, V, W, String].each { |k| us.each { |n| p u(k, n, true), k.respond_to?(n), [k, 1][ARGV.size].respond_to?(n, true) } }
p us.map { |n| W.respond_to?(n, true) }
