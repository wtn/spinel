# object_space.rb -- ObjectSpace.each_object, which spinel does not have.
#
# Fluxpinel has a table of its classes and modules, which answers
# each_object(Class), each_object(Module) and each_object of a singleton
# class (the subclasses of a class). For a class or a module of the program
# it walks the heap after a full collection. A builtin class, and no
# argument, is a NotImplementedError: the values of the runtime that a
# program never sees are in the heap too. Fluxpinel loads this file with
# ObjectSpace (fx_autoload_ran of src/load.c).
module ObjectSpace
  module Classes__
    native_func :list, [:any], :any, "fx_class_list"
    native_func :objects, [:any], :any, "fx_object_list"
  end

  def self.each_object(mod = (every = true), &blk)
    raise TypeError, "class or module required" unless every || Module === mod
    return to_enum(:each_object, *(every ? [] : [mod])) unless blk
    found = every ? nil : mod <= Module ? Classes__.list(mod) : Classes__.objects(mod)
    raise NotImplementedError, "ObjectSpace.each_object of #{every ? "every object" : mod}: only a class of the program has a list" unless found
    found.each(&blk)
    found.size
  end

  def self.garbage_collect(...) = GC.start(...)
end
