# A module mixed into File or IO comes before File::Constants, and after the class's own constants.
module Flags
  RDONLY = 8
  WRONLY = 9
  SEPARATOR = :mine
end
module Seeks
  SEEK_SET = 7
  CREAT = 6
end
module App
  class Log
    include Comparable
  end
end
p File::WRONLY, File::Stat
class File
  prepend Flags
end
class IO
  include Seeks
end
p File::RDONLY, File.const_get(:RDONLY), File.const_get("WRONLY"), ::File::WRONLY
p File::SEPARATOR, File.const_get(:SEPARATOR)
p IO::SEEK_SET, IO.const_get(:SEEK_SET), File::SEEK_SET, IO::CREAT, File::CREAT, File.const_get(:CREAT)
module Late
  LOCK_NB = "late"
  Stat = 5
end
p File::LOCK_NB
File.include(Late)
p File::LOCK_NB, File::Stat

# File::Constants holds its own
p File::Constants::RDONLY, File::Constants::LOCK_EX
