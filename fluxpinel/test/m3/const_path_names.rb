# const_get, const_defined? and const_source_location of a path name, and the NameError of a bad name
module A; X = 1; module B; Y = 2; end; class C; Z = 3; end; end
class P; PC = 4; end
class Q < P; end
def t; yield; rescue Exception => e; puts "#{e.class}: #{e.message}"; end
t { p Object.const_get("A::B") }
t { p Object.const_get("A::B::Y") }
t { p Object.const_get("::A::X") }
t { p Object.const_get("A::Nope") }
t { p Object.const_get("A::B::Nope") }
t { p Object.const_get("A::X::Y") }
t { p Object.const_get("A::") }
t { p Object.const_get("::") }
t { p Object.const_get("") }
t { p Object.const_get("A:B") }
t { p Object.const_get("A::b") }
t { p Object.const_get("a") }
t { p Object.const_get("A::B::") }
t { p Object.const_get(:"A::B") }
t { p Object.const_get("Nope::B") }
t { p A.const_get("B::Y") }
t { p A.const_get("::A::X") }
t { p A.const_get("String") }
t { p A.const_get("String", false) }
t { p A.const_get(:String, false) }
t { p Q.const_get(:PC) }
t { p Q.const_get(:PC, false) }
t { p Q.const_get("PC", false) }
t { p A.const_get("B::String") }
t { p A.const_get("B::String", false) }
t { p A.const_get("B::Y", false) }
t { p A.const_get("C::Z", false) }
t { p A.const_get("X::Y") }
t { p Object.const_defined?("A::B::Y") }
t { p Object.const_defined?("A::B::Nope") }
t { p Object.const_defined?("A::X::Y") }
t { p Object.const_defined?("::A") }
t { p Object.const_defined?("A::") }
t { p Object.const_defined?("") }
t { p Object.const_defined?("a") }
t { p Object.const_defined?("A::b") }
t { p Object.const_defined?("Nope::B") }
t { p Object.const_defined?(:"A::B") }
t { p A.const_defined?("B::String") }
t { p A.const_defined?("B::String", false) }
t { p Q.const_defined?("PC", false) }
t { p Q.const_defined?("PC") }
t { p Object.const_get("A::B", false) }
t { p Object.const_get("A:B") }
t { p Object.const_get("A:") }
t { p Object.const_get(":A") }
t { p Object.const_get("A B") }
t { p Object.const_get("A-B") }
t { p Object.const_get("A::B C") }
t { p Object.const_get("A:::B") }
t { p Object.const_get("A::::B") }
t { p Object.const_get(":::A") }
t { p Object.const_get("Foo?") }
t { p Object.const_get("A!") }
t { p Object.const_get("A=") }
t { p Object.const_get("@a") }
t { p Object.const_get("A::@a") }
t { p Object.const_get("É") }
t { p Object.const_get("A1") }
t { p Object.const_get("_A") }
t { p Object.const_defined?("A:B") }
t { p Object.const_defined?("A B") }
t { p Object.const_defined?("A:::B") }
t { p Object.const_defined?("Foo?") }
t { p Object.const_defined?("@a") }
t { p Object.const_defined?(":A") }
t { p Object.const_set("A::B", 1) }
t { p Object.const_set("a", 1) }
t { p Object.const_set("A B", 1) }
t { p Object.const_set("", 1) }
t { p Object.const_set("Foo?", 1) }
t { p(Object.const_source_location("A::B")&.last) }
t { p(Object.const_source_location("A::X::Y")&.last) }
t { p(Object.const_source_location("A::Nope")&.last) }
t { p(Object.const_source_location("::A")&.last) }
t { p(Object.const_source_location("a")&.last) }
t { p(Object.const_source_location("A:B")&.last) }
t { p(Object.const_source_location("")&.last) }
t { p(Object.const_source_location("A::")&.last) }
