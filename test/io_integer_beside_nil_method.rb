# An IO's Integer methods on a boxed value, beside a class of the program's
# whose methods of those names answer nil and which makes no instance.
class Unused
  def fileno(*) = nil
  def tell(*) = nil
  def pos(*) = nil
  def lineno(*) = nil
  def readbyte(*) = nil
  def write(*) = nil
  def pwrite(*) = nil
  def write_nonblock(*) = nil
  def rewind(*) = nil
  def fsync(*) = nil
  def sysseek(*) = nil
  def fcntl(*) = nil
end
# (this one is made)
class Seeker
  def seek(n) = n > 2 ? n : nil
  def pos(*) = @pos
end

def fileno(x) = x.is_a?(IO) ? x.fileno : x
def readers(x) = [x.tell, x.readbyte, x.pos, x.lineno, x.rewind]
def writers(x) = [x.write("abc"), x.write("d", 5), x.fsync, x.pwrite("z", 0), x.write_nonblock("e")]
def last(x)
  y = x.write("f")
  y.nil? ? "nil" : y + 1
end
def seek(x, n) = x.seek(n)
def sysseek(x) = x.sysseek(1)
def flags(x) = x.fcntl(1)
def too_many(x) = x.tell(1)
def safe(x) = x&.pos

p fileno($stdin), fileno("a")
PATH = "io_integer_beside_nil_method.#{Process.pid}.txt"
begin
  [File.open(PATH, "w+"), $stdin, 3].each do |v|
    next p(fileno(v).class) unless v.is_a?(File)
    p writers(v), last(v)
    p seek(v, 0), readers(v)
    p flags(v).class
    begin
      too_many(v)
    rescue ArgumentError => e
      puts e.message
    end
    v.close
  end
  File.open(PATH) { |f| p sysseek(f), safe(f), f.read }
  p safe(Seeker.new), safe(nil)
  p seek(Seeker.new, 1), seek(Seeker.new, 3)
  begin
    readers(3)
  rescue NoMethodError => e
    puts e.message
  end
ensure
  File.delete(PATH)
end
