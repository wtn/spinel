# Code the load record has not seen (--dump-load-record,
# record_autoload_recv_main.rb.load-record): an autoload with a receiver
# loads its file where it runs, as a require of the path does, so the
# record sees every file.
class Box
  def get = 1
  def get = 2
end
self.autoload(:Later, File.join(__dir__, "autoload_lib")) if ARGV.size > 9
p Box.new.get
