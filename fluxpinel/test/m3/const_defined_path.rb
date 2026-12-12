# const_defined? reads a path as const_get does; a name that is no Symbol or String is a TypeError.
class M; class T; X = 1; end; end
p M.const_defined?("T::X"), Object.const_defined?("M::T::X"), M.const_defined?("T::Nope")
p((Object.const_get(42) rescue [$!.class, $!.message]))
p((Object.const_defined?(42) rescue [$!.class, $!.message]))
p((Object.const_set(42, 1) rescue [$!.class, $!.message]))
p((Object.const_get(nil) rescue [$!.class, $!.message]))
p((M.const_defined?("T::X::Y") rescue [$!.class, $!.message]))
p((M.const_defined?("T::x") rescue [$!.class, $!.message]))
p((M.const_defined?("T::") rescue [$!.class, $!.message]))
p((M.const_defined?(:"T::X") rescue [$!.class, $!.message]))
p M.const_defined?("::M"), M.const_defined?("String"), M.const_defined?("T::String"), M.const_defined?("T", false), Object.const_defined?("M::T", false)
p((M.const_defined?("") rescue [$!.class, $!.message]))
