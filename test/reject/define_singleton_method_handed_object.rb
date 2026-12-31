# spinel: reject-unsupported: Module#define_method with a block or Proc the method is handed
# define_singleton_method on an object with a Proc the method is handed.
def name_it(obj, run)
  obj.define_singleton_method(:run, &run)
end
p name_it(Object.new, proc { 1 })
