class Array
  def each(*a)
    return a.size if !a.empty?
    i = 0
    while i < size
      yield self[i]
      i += 1
    end
    self
  end
end

class Tool; def each; yield 1; end; end

def t(x) = (x.each(1) { |v| })
p [1].each(1)
x = [[1, 2], Tool.new][ARGV.size]
p t(x)
y = [[1, 2], {a: 1}][ARGV.size]
r = []
y.each { |v| r << v }
p r
