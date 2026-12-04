# A block pass to a filter a Hash has too, on a local set from the
# parameter, a global or a class variable that holds an Integer Array at
# one call and a Hash at a later one: the Hash's block takes the key and
# the value.
def lc_ki(o, &b) = (x = o; x.keep_if(&b))
def lc_sb(o, &b) = (x = o; x.select!(&b))
def lc_fb(o, &b) = (x = o; x.filter!(&b))
def lc_rb(o, &b) = (x = o; x.reject!(&b))
def lc_di(o, &b) = (x = o; x.delete_if(&b))
def lc_sl(o, &b) = (x = o; x.select(&b))
def lc_fl(o, &b) = (x = o; x.filter(&b))
def lc_rj(o, &b) = (x = o; x.reject(&b))
def gv_ki(o, &b) = ($g = o; $g.keep_if(&b))
def gv_rj(o, &b) = ($g = o; $g.reject(&b))
class K
  def self.cv_sl(o, &b) = (@@c = o; @@c.select(&b))
  def self.cv_di(o, &b) = (@@c = o; @@c.delete_if(&b))
end

ev = proc { |x| x.even? }
p lc_ki([1, 2, 3, 4], &ev), lc_sb([1, 2, 3, 4], &ev), lc_fb([1, 2, 3, 4], &ev), lc_rb([1, 2, 3, 4], &ev)
p lc_di([1, 2, 3, 4], &ev), lc_sl([1, 2, 3, 4], &ev), lc_fl([1, 2, 3, 4], &ev), lc_rj([1, 2, 3, 4], &ev)
p gv_ki([1, 2, 3, 4], &ev), gv_rj([1, 2, 3, 4], &ev), K.cv_sl([1, 2, 3, 4], &ev), K.cv_di([1, 2, 3, 4], &ev)

[{ a: 1, b: 2, c: 3 }].each do |h|
  seen = []
  p lc_ki(h.dup) { |k, v| seen << [k, v]; v.odd? }, seen
  p lc_sb(h.dup) { |k, v| v > 1 }, lc_fb(h.dup) { |k, v| k == :a }
  p lc_rb(h.dup) { |k, v| v == 2 }, lc_di(h.dup) { |k, v| v < 3 }
  p lc_sl(h) { |k, v| v.odd? }, lc_fl(h) { |k, v| k != :c }, lc_rj(h) { |k, v| v.odd? }
  p gv_ki(h.dup) { |k, v| v.odd? }, gv_rj(h) { |k, v| v.odd? }
  p K.cv_sl(h) { |k, v| v > 1 }, K.cv_di(h.dup) { |k, v| v > 1 }
  p h
end
