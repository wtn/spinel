# spinel: reject-unsupported: nil written into a non-nullable Integer slot: parameter o of ==
t = ARGV.empty?
class TrueClass
  def ==(o) = o.nil?
end
p t == nil, t == 1
