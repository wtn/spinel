# a private or protected method of a reopened exception class is refused to a
# caller with a receiver, and respond_to? of a name read at run time shows it
class StandardError
  def base = "b"
end
class KeyError
  def secret = "s"
  private :secret
  protected def held = "p"
  private
  def tail = "t"
  public
  def open_one = "o"
end

e = KeyError.new("x")
[-> { e.secret }, -> { e.held }, -> { e.tail }, -> { e&.tail }, -> { e.open_one },
 -> { e.send(:tail) }, -> { e.public_send(:tail) }].each do |l|
  begin
    puts l.call
  rescue NoMethodError => x
    puts x.message
  end
end
%w[base secret held tail open_one nope].each { |n| p [n, e.respond_to?(n), e.respond_to?(n, true)] }
