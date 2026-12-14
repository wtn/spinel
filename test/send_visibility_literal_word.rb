# A send of a literal visibility word, and of one a local gives, still edits
# the method's visibility.
class Cb
  def call = "cb"
  def self.hide(n) = send(:private, n)
  def other = "o"
  def self.hide2(n, hide)
    v = hide ? :private : :public
    send(v, n)
  end
end
Cb.hide(:call)
Cb.hide2(:other, true)
begin; Cb.new.call; rescue NoMethodError => e; puts e.message; end
begin; Cb.new.other; rescue NoMethodError => e; puts e.message; end
