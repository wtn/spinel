# a bare gets reads the line in a class whose subclass defines gets and has
# no instance
class Reader
  def read = gets
  def need = readline
  def shout
    l = gets
    l.nil? ? "none" : l.chomp.upcase
  end
  def rest
    n = 0
    n += 1 while gets
    n
  end
end

class Fixed < Reader
  def gets = nil
end

class Number < Reader
  def gets = 5
end

class Below < Reader
end

r = Reader.new
p r.read, Below.new.read
p r.need
p r.shout
p r.rest
p r.shout
begin
  r.need
rescue EOFError => e
  puts e.message
end
