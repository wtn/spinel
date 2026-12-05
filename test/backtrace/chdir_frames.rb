# A backtrace's line numbers after the program changes directory: the line
# lookup reads the program's file, found by the path the program started with
def inner
  raise "boom"
end

begin
  Dir.chdir("/")
  inner
rescue => e
  puts e.backtrace
end
