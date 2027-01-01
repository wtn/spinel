def each_cls(z)
  if z.is_a?(Array)
    :ary
  else
    :int
  end
end

def map_cls(z)
  if z.is_a?(Array)
    :ary
  else
    :int
  end
end

def new_cls(z)
  case z
  when Array then :ary
  else :int
  end
end

def kw_cls(o:)
  if o.is_a?(Array)
    :ary
  else
    :int
  end
end

e = []
[[1, e]].each { |_, z| p each_cls(z) }
p [[1, e]].map { |_, z| map_cls(z) }
n = Array.new
[[1, n]].each { |_, z| p new_cls(z) }
[1, e].each { |z| p kw_cls(o: z) }

p each_cls(5)
p map_cls(5)
p new_cls(5)
p kw_cls(o: 5)
