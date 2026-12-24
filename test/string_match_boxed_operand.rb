class Matcher
  private

  def =~(value)
    puts value
    raise ArgumentError, "from matcher"
  end
end

class Source
  def text
    puts "text"
    "éPost"
  end

  def pattern(value)
    puts "pattern"
    value
  end
end

source = Source.new
[/Post/, "Post", Matcher.new, nil, /missing/].each do |value|
  begin
    p(source.text =~ source.pattern(value))
  rescue StandardError => error
    puts "#{error.class}: #{error.message}"
  end
end
