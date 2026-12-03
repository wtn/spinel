# A reopened Array's own push takes the call a same-named forwarder makes
# with a splat and a block.
class Array
  def push(*xs, &b) = "own push #{xs.size}"
end
class Own
  def push(*args, &blk) = [1].push(*args, &blk)
end
p Own.new.push(1, 2)
