# Brace-less string-keyed pairs into a String subclass's gsub(*, **), which
# CRuby passes on to to_str.gsub as one positional Hash

class Buf < String
  def gsub(*, **)
    to_str.gsub(*, **)
  end
end

b = Buf.new("x&z")
p b.gsub(/[xz]/, "x" => "1", "z" => "3")
p b.gsub(/[xz]/, { "x" => "1" })
p b.gsub("&", "+")
