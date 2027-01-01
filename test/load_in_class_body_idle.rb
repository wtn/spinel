# Loads in class bodies that are not compiled, in a program where they change
# nothing: each other load of the program is compiled as before.
DIR = "load_in_class_body_idle"
class Twice
  load "#{__dir__}/load_in_class_body_idle/empty.rb"
  load "#{__dir__}/load_in_class_body_idle/empty.rb"
end
module Computed
  load ENV.fetch("LOAD_IN_CLASS_BODY", "#{__dir__}/#{DIR}/empty.rb")
end
if ARGV.any?
  class Skipped
    load "#{__dir__}/load_in_class_body_idle/leaf.rb"
  end
  class Paths
    load "#{__dir__}/load_in_class_body_idle/paths.rb"
  end
end
load "#{__dir__}/load_in_class_body_idle/leaf.rb"
p Twice, Computed, defined?(Skipped)
