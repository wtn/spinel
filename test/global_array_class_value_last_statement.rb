# A class read out of a global Array lists its methods when the
# iteration is the program's last statement: its value is thrown away,
# so the Array is not handed on.

class Alpha
  def test_a = :a
  def helper = :h
  private def hidden = :x
end

class Beta
  def test_b = :b
end

$kinds = [Alpha, Beta]
$kinds.each { |k| p k.name }

$more = [Alpha]
$more << Alpha
$classes = [Alpha]
$classes << Beta
$classes.each do |k|
  p k.public_instance_methods(false).sort
  p k.instance_methods(false).sort
  p k.private_instance_methods(false)
end
