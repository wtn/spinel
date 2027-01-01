# self.`("cmd") calls a top-level def of `
def `(s) = "top:" + s
class R
  def run = self.`("a")
end
p R.new.run, self.`("b"), `c`
