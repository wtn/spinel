# A const_get in a method of an extended module, run before and after an include of its receiver that brings a constant of
# the same name: the include's constant is read once the include has run (Values::Token the second time), which the
# lookup cannot say, so the call is refused where it is written
class Token; end
module Values; class Token; end; end
class Target; end
module Reader; def token = Target.const_get(:Token); end
class Caller; extend Reader; end
p Caller.token
class Target; include Values; end
p Caller.token
