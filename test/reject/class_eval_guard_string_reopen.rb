# The program adds String#shout, so the guard's answer depends on the order of the reopening: the class_eval stays
class Buf < String
  NAMES = %w(shout capitalize)
  NAMES.each do |m|
    if m.respond_to?(m)
      class_eval "def wrap_#{m} = to_str.#{m}"
    end
  end
end

class String
  def shout = upcase + "!"
end

p Buf.new("a").respond_to?(:wrap_shout)
