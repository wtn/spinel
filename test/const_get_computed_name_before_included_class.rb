# a computed name read before and after the `class X` of an included module: each site reads what it reaches where it stands
module M; end
class Base; class X; end; end
class Child < Base; include M; end
nm = %w[X][0]
p Child.const_get(nm)
module M; class X; end; end
p Child.const_get(nm)
