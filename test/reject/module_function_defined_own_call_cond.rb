# `defined?(SU.zz)` in SU's body asks the module's own method, which answers by what has run: the arms stay refused
module SU
  if defined?(SU.zz)
    def zz(a) = 1
  else
    def zz(a) = 2
  end
  module_function :zz
end
p SU.zz(1)
