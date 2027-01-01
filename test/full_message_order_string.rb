# order: of full_message takes a String too.
e = begin
  begin
    raise "in"
  rescue
    raise ArgumentError, "out"
  end
rescue => x
  x
end

def texts(s) = s.scan(/in \(|out \(|Traceback/)

p texts(e.full_message(highlight: false, order: "bottom"))
p texts(e.full_message(highlight: false, order: :bottom))
p texts(e.full_message(highlight: false, order: "top"))
["side", :side, 5, [1]].each do |order|
  e.full_message(order: order)
rescue ArgumentError, TypeError => x
  puts "#{x.class}: #{x.message}"
end
