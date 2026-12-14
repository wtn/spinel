# A send of a visibility word that a parameter gives (`v = :private`) is
# refused: the run's edit log traces literal words, and the send would raise
# NoMethodError for the word at run time.
class Cb
  def call = "cb"
  def self.hide(n, v = :private) = send(v, n)
end
Cb.hide(:call)
