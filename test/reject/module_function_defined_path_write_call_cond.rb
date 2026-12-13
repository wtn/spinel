# a constant written from outside the module (`SU::X = SU`, a scoped path write) may be the module itself: its `defined?` asks the module's own method
module SU
  if defined?(X.zz)
    def zz(a) = [:new, a]
  else
    def zz(a) = [:old, a]
  end
  module_function :zz
end
SU::X = SU
p SU.zz(5)
