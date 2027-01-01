# s += obj and s <<= obj, where obj has to_str, and a String attribute's +=.
class Word
  def to_str = "q"
end
class Plain; end
class Note
  attr_accessor :text
  def initialize = @text = +"a"
end

def check
  p yield
rescue TypeError, NoMethodError => e
  puts "#{e.class}: #{e.message}"
end

check { s = "a"; s += Word.new; s }
check { s = +"a"; t = s; s <<= Word.new; [s, t.equal?(s)] }
check { s = "a"; w = Word.new; 3.times { s += w }; s }
check { s = "a"; s += Plain.new; s }
check { s = [+"a", 1][0]; s <<= Word.new; s }
check { h = {k: +"a"}; h[:k] += Word.new; h }
check { a = [+"a"]; a[0] += Word.new; a }

# the operand runs before the nil check, and is never turned to text by to_s
check { n = Note.new; n.text += Word.new; n.text }
check { n = Note.new; n.text += [Word.new, 1][0]; n.text }
check { n = Note.new; n.text += [5, "s"][0]; n.text }
check { n = Note.new; n.text += nil; n.text }
check { n = Note.new; n.text = nil; n.text += "s"; n.text }
check { n = Note.new; n.text += (n.text = +"z"; "r"); n.text }
