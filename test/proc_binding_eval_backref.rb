# `block.binding.eval("proc { |m| $~ = m }")` makes a Proc that sets $~ in
# the frame the block was made in, as ActiveSupport's
# set_block_back_references does before it calls the block: the block then
# reads the groups of the match its caller made. A proc no block of the
# program made raises ArgumentError.
def set_back(block, md)
  block.binding.eval("proc { |m| $~ = m }").call(md)
rescue ArgumentError => e
  puts "ArgumentError: #{e.message}"
end

def wrap(&block)
  "xay" =~ /(a)/
  set_back(block, $~)
  p $1
  block.call
end

"q" =~ /(q)/
p wrap { $1 }
p $1

class Widget
  def run
    "zz" =~ /(z)/
    r = wrap { [$1, $~.pre_match] }
    [r, $1]
  end
end
p Widget.new.run

def maker
  "r" =~ /(r)/
  proc { $1 }
end
made = maker
"xby" =~ /(b)/
set_back(made, $~)
"c" =~ /(c)/
p made.call
p $1

copy = made.dup
"kd" =~ /(d)/
set_back(copy, $~)
p made.call

setter = made.binding.eval("proc { |m| $~ = m }")
"e" =~ /(e)/
setter.call($~)
p made.call
setter.call(nil)
p made.call

set_back(:upcase.to_proc, $~)
begin
  set_back(made, 1)
rescue TypeError => e
  puts "TypeError: #{e.message}"
end
begin
  :upcase.to_proc.binding.receiver
rescue ArgumentError => e
  puts "ArgumentError: #{e.message}"
end

items = [made, 3]
"fg" =~ /(g)/
items[0].binding.eval("proc { |m| $~ = m }").call($~)
p made.call
begin
  items[1].binding.eval("proc { |m| $~ = m }")
rescue NoMethodError => e
  puts "NoMethodError: #{e.message}"
end

def quiet_block
  "q" =~ /(q)/
  saved = $~
  pr = proc { 42 }
  "a" =~ /(a)/
  pr.binding.eval("proc { |m| $~ = m }").call(saved)
  $1
end
p quiet_block

class Widget
  def again
    pr = proc { $1 }
    setter = pr.binding.eval("proc { |m| $~ = m }")
    [setter.binding.receiver.equal?(self), setter.binding.eval("proc { |m| $~ = m }").call("hi".match(/(h)/)) && pr.call]
  end
end
p Widget.new.again
p maker.binding.eval("proc { |m| $~ = m }").call("zw".match(/(w)/)).class
