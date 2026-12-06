# A Hash a block built, passed on through a union-typed parameter to one
# that an inline signature pins to Hash[String, Integer] or
# Hash[String, String], keeps its entries.
class Array
  def index_with
    to_h { |elem| [elem, yield(elem)] }
  end
end

class Counts
  #: (Hash[String, Integer]) -> void
  def initialize(counts)
    @counts = counts
  end

  def [](key) = @counts[key]
  def size = @counts.size
end

class Labels
  #: (Hash[String, String]) -> void
  def initialize(labels)
    @labels = labels
  end

  def [](key) = @labels[key]
end

class Builder
  #: (Hash[String, Integer] | Counts) -> Counts
  def counts_for(source)
    Counts.new(source)
  end

  #: (Hash[String, String] | Labels) -> Labels
  def labels_for(source)
    Labels.new(source)
  end
end

b = Builder.new
c = b.counts_for(["id", "name"].index_with { 7 })
p c["id"], c["name"], c.size
d = b.counts_for({ "x" => 1 })
p d["x"]
l = b.labels_for(["a", "b"].index_with { |k| k * 2 })
p l["a"], l["b"]
