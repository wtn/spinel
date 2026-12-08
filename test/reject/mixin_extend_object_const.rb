# extend calls Feature.extend_object(B) before the mixin; `def Feature.x`
# defines it, so the def is refused.
module Feature
end

def Feature.extend_object(obj)
  puts "extend_object #{obj}"
  super
end

class B
  extend Feature
end
