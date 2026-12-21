# An exception's attribute writer that an undef or a remove_method took
# away, called on a value whose class only the run knows, and the value of
# an assignment that has no type of its own.
class Gone < StandardError
  attr_accessor :code
  undef code=
end
class Below < Gone
end
class Again < Gone
  attr_writer :code
end
class Removed < StandardError
  attr_accessor :code
  remove_method :code=
end
class Kept < StandardError
  attr_accessor :code
end
class Quiet < StandardError
  attr_accessor :note
  undef note=
end

def try
  yield
rescue NoMethodError => n
  puts n.message
end

[Gone, Below, Again, Removed, Kept, IOError].each do |k|
  begin
    raise k
  rescue Gone, Removed, Kept, IOError => e
    p k
    try { e.code = 1 }
    try { e.send(:code=, 2) }
    try { e.public_send(:code=, 3) }
    try { $!.code = 4 }
    try { p e.code }
  end
end

begin
  raise Quiet
rescue Quiet, IOError => e
  p e.respond_to?(:note=), e.respond_to?(:note)
  try { e.note = 1 }
end

# `&.` and a proc's tail, written or not
class Slot < StandardError
  attr_accessor :a, :b, :c, :d
  def initialize(m = "slot")
    super
    @a = 1
    @b = 2
    @c = 3
    @d = 4
  end
end

def safe(k, w)
  raise k
rescue Slot, IOError => e
  e&.a = nil if w
  e.a
end

def tail(k, w)
  raise k
rescue Slot, IOError => e
  w ? (e.b = []) : 0
end

def held(k, w)
  raise k
rescue Slot, IOError => e
  pr = proc { |v| e.c = v }
  p pr.call(5) if w
  e.c
end

def plain(k)
  raise k
rescue Slot, IOError => e
  e.d = nil
  e.d
end

p safe(Slot, false), safe(Slot, true)
p tail(Slot, false), tail(Slot, true)
p held(Slot, false), held(Slot, true)
p plain(Slot)
try { safe(IOError, true) }

# an Integer or nil a method of the exception's gives
class Finder < StandardError
  attr_accessor :pos
  def at(s) = s.index("x")
end
begin
  raise Finder
rescue Finder, IOError => e
  p e.at("ax"), e.at("a"), e&.at("a")
  pr = proc { |s| e.pos = e.at(s) }
  p pr.call("x"), pr.call("k"), e.pos
end

# a writer a module takes away, and a parent's remove_method
module Undone
  attr_accessor :size
  undef size=
end
module Dropped
  attr_accessor :size
  remove_method :size=
end
module Front
  attr_accessor :size
  undef_method :size=
end
class IncUndone < StandardError
  include Undone
end
class IncDropped < StandardError
  include Dropped
end
class PreFront < StandardError
  prepend Front
  attr_accessor :size
end
class Sized < StandardError
  attr_accessor :size
  remove_method :size=
end
class BelowSized < Sized
end
[IncUndone, IncDropped, PreFront, BelowSized].each do |k|
  begin
    raise k
  rescue Undone, Dropped, Front, Sized, IOError => e
    try { e.size = 5 }
    try { e.send(:size=, 6) }
    p e.size
  end
end

# the value of a block, called on where the method yields
class Held < StandardError
  attr_accessor :v
end
def shown = puts(yield.inspect)
begin
  raise Held
rescue Held, IOError => e
  shown { e.v = [] }
  shown { e.v = {} }
  shown { e.v = 5; e.v }
  shown { e.v = "s"; e.v }
  shown { e.v = { k: 1 }; e.v[:k] }
end
