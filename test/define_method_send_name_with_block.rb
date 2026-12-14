class Word
  [:upcase, :downcase].each do |name|
    define_method(name) { |*args, &block| "Ab".public_send(name, *args, &block) }
  end
end

puts Word.new.upcase
puts Word.new.downcase
