# A method of the program named push (or concat, unshift, append) that hands
# its rest and block on to an Array's builtin of the name: the splat spreads.
class Box
  def push(*args, &blk) = arr.push(*args, &blk)
  def append(*args, &blk) = arr.public_send(:append, *args, &blk)
  def unshift(*args, &blk) = arr.unshift(*args, &blk)
  def concat(*args, &blk) = arr.concat(*args, &blk)
  define_method(:prepend) { |*args, &blk| arr.send(:prepend, *args, &blk) }
  def arr = (@arr ||= [1, 2, 3])
end
p Box.new.push(9), Box.new.push(4, 5), Box.new.push
p Box.new.append(7, 8), Box.new.unshift(0), Box.new.concat([6], [7]), Box.new.prepend(:a, :b)
p Box.new.push(9) { :ignored }

class Module
  def fwd(n, to:) = define_method(n) { |*args, &blk| send(to).public_send(n, *args, &blk) }
end
class Fwd
  fwd :push, to: :arr
  fwd :concat, to: :arr
  fwd :each_slice, to: :arr
  def arr = (@arr ||= [1, 2, 3])
end
p Fwd.new.push(9), Fwd.new.concat([4, 5]), Fwd.new.each_slice(2).to_a

