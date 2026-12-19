pr = nil
x = 5
begin
  x.tap(&pr)
rescue LocalJumpError => err
  p err.class, err.message
end
begin
  1.tap(&pr)
rescue LocalJumpError => err
  p err.class, err.message
end
begin
  "s".tap(&pr)
rescue LocalJumpError => err
  p err.class
end
p 7.tap { |v| v + 1 }
begin
  x.tap(&pr)
rescue LocalJumpError => err
  p err.reason
end
