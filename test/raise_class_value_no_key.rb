# raise of an exception class held in a value records no key and no receiver
def try
  p yield
rescue ArgumentError => e
  puts e.message
end

[KeyError, NameError, NoMethodError, FrozenError, NoMatchingPatternKeyError].each do |c|
  [-> { raise c }, -> { raise(c, "given") }, -> { raise(c, "giv" + "en", cause: nil) }].each do |l|
    l.call
  rescue StandardError, NoMatchingPatternError => e
    p e.class, e.message
    try { e.key } if e.respond_to?(:key)
    try { e.receiver } if e.respond_to?(:receiver)
  end
end

def pick(list) = list.first
begin
  raise(pick([NameError, 1]), "undefined method 'zork' for nil")
rescue NameError => e
  p e.name
  try { e.receiver }
end

begin
  raise NoMatchingPatternKeyError
rescue NoMatchingPatternKeyError => e
  try { e.key }
  try { e.matchee }
end

begin
  { a: 1 }.fetch(:b)
rescue KeyError => e
  p e.key, e.receiver
  c = e.class
  begin
    raise c, e.message
  rescue KeyError => f
    puts f.message
    try { f.key }
  end
end
