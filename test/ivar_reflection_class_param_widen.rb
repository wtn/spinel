class Q5
  def self.v=(x)
    @v = x
  end

  def self.v = @v
end

class Q6
  def self.name_s=(x)
    @name_s = x
  end

  def self.name_s = @name_s

  def self.list=(x)
    @list = x
  end

  def self.list = @list
end

def put(o, n, v) = o.instance_variable_set(n, v)

Q5.v = 3
put(Q5, "@v", "s")
p Q5.v
put(Q5, "@v", 9)
p Q5.v
put(Q5, "@v", 1.5)
p Q5.v
put(Q5, "@v", nil)
p Q5.v
put(Q5, "@v", [1, 2])
p Q5.v

Q6.name_s = "a"
put(Q6, "@name_s", 7)
p Q6.name_s
put(Q6, "@name_s", nil)
p Q6.name_s
put(Q6, "@name_s", "z")
p Q6.name_s

Q6.list = [1]
put(Q6, "@list", "x")
p Q6.list
put(Q6, "@list", [3, 4])
p Q6.list
put(Q6, "@list", 2.5)
p Q6.list
