# A String subclass whose gsub forwards anonymous * and ** to to_str.gsub,
# with the block passed on or wrapped, as SafeBuffer's gsub does

class Buf < String
  def gsub(*, **, &block)
    if block
      to_str.gsub(*, **) { |*params| block.call(*params) }
    else
      to_str.gsub(*, **)
    end
  end

  def sub(*, **, &block)
    to_str.sub(*, **, &block)
  end
end

b = Buf.new("x&y&z")
p b.gsub("&", "+")
p b.gsub("&") { "+" }
p b.gsub(/&/) { |m| m * 2 }
p b.gsub(/[xz]/, { "x" => "1", "z" => "3" })
p b.sub("&", "-")
p b.sub("&") { "#" }
p b.sub(/z/) { |m| m.upcase }
