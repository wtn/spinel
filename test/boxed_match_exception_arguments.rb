def match(receiver, arg) = receiver =~ arg
[1, "abc"].each do |v|
  begin
    p match(v, /a/)
  rescue NoMethodError => e
    p e.receiver, e.args
  end
end
def check(receiver, arg)
  receiver =~ arg
rescue NoMethodError => e
  p e.receiver, e.args
end
[1, "abc"].each { |v| [1, /a/].each { |pat| check(v, pat) } }
