# A `private` section in a class body that does not run leaves the method public.
class B
  def bump(v) = v
  private
  def peek = 1
  public
end
if ARGV.size > 0
  class B
    private
    def bump(v) = -v
    public
    def peek = 2
  end
end
p B.new.bump(7)
p B.new.send(:peek)
p((B.new.peek rescue $!.class))

class C
  def bump(v) = v
end
if ARGV.empty?
  class C
    private
    def bump(v) = -v
  end
end
p((C.new.bump(7) rescue $!.class))
p C.new.send(:bump, 7)
