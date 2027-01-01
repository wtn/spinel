# A hash that a class_eval gives NilClass, asked by a proc and a Hash's
# default block written above it, in a program that calls any? with a pattern.
def kept(&b) = b
pr = kept { nil.hash }
t = Hash.new { |_, k| [k, nil.hash] }
NilClass.class_eval { def hash = 5 }
p pr.call, t[1]
p [1, nil].any?(nil)
