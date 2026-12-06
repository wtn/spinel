class A
  @deps = [1]
end

class B
end

class C
end

def put(owner, name, v) = owner.instance_variable_set("@#{name}", v)
def get(owner, n) = owner.instance_variable_get(n)
def tag(k, n, v) = k.instance_variable_set(n, v)

put(B, "deps", [2])
p get(B, :@deps), get(A, "@deps")
p get(C, :@missing)
p tag(C, :@z, 5), get(C, :@z)
name = "@dyn"
p get(C, name), put(C, "dyn", "s"), get(C, name)
p get(A, :@deps).equal?(get(A, "@deps"))

class B1
end

["@", "@1", "@a b", "@@a", "@a?", "foo"].each do |n|
  begin
    put(B1, n[1..] || n, 1) if false
    tag(B1, n, 1)
  rescue NameError => e
    puts e.message
  end
  begin
    get(B1, n)
  rescue NameError => e
    puts e.message
  end
end
