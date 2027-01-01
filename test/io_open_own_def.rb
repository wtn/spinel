# IO.open of the program, given to IO under another spelling of the constant
case ARGV.size
when 0
  def (IO).open(x) = [:own, x]
when 1
  Object::IO.define_singleton_method(:open) { |x| [:other, x] }
end

p IO.open(1)
