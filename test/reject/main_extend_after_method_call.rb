# A method run before and after main extends a module of the name. (CRuby prints "top 1" and "K 1".)
module K
  def ns(n) = "K #{n}"
end
def ns(n) = "top #{n}"
def go = ns(1)
p go
extend K
p go
