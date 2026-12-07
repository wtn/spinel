# A `return` in the block of `new` on a Class value that may be a Hash
# subclass with Hash's own initialize returns from the method around the
# call when a missing key runs the block, as for Hash.new.

class PH < Hash; end

def ret(k)
  h = k.new { |hh, key| return [:r, key] }
  h[:x]
  :e
end
p ret(PH), ret(Hash), ret([PH, String].first)
