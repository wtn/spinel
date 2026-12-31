# A file that a method, an at_exit block or a proc loads reads the constants
# it has written before, whether or not the load runs.
class Loader
  def never
    require_relative "constant_path_in_file_loaded_late_lib/never"
    LateNever::TABLE
  end
end

at_exit do
  require_relative "constant_path_in_file_loaded_late_lib/exit"
  p LateExit::TABLE
end

pr = proc do
  require_relative "constant_path_in_file_loaded_late_lib/proc"
  LateProc::TABLE
end

p Loader.new.respond_to?(:never), pr.class
p defined?(LateNever), defined?(LateExit), defined?(LateProc)
