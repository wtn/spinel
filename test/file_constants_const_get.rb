# File::Constants finds its own constants by const_get and const_defined?.
RDONLY = 77
module Flags
  RDONLY = 9
end
class File
  include Flags
end

p File::Constants.const_get(:RDONLY) == 0
p File::Constants.const_get("WRONLY") == File::WRONLY
p File::Constants.const_get(:LOCK_EX, false) == File::LOCK_EX
p File::Constants.const_get(:NULL)
p %i[RDONLY APPEND].map { |name| File::Constants.const_get(name) } == [0, File::APPEND]
p File::Constants.const_defined?(:RDONLY), File::Constants.const_defined?("LOCK_SH", false)
p File::Constants.const_defined?(:SEEK_SET), File::Constants.const_defined?(:NOPE)
p File::Constants.const_get(:String)
[
  -> { File::Constants.const_get(:SEEK_SET) },
  -> { File::Constants.const_get(:String, false) },
  -> { File::Constants.const_get(%i[NOPE RDONLY][0]) },
  -> { Process::Status.const_get(:NOPE) },
].each do |read|
  read.call
rescue NameError => e
  puts e.message
end
