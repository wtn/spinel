# spinel: reject-unsupported: Object#define_singleton_method is not supported by AOT compilation
# define_singleton_method as a condition, on main.
p 3 if define_singleton_method(:three) { 3 }
