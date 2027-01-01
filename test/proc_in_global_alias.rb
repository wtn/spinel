# a Proc written through a global's alias and called through the original name
alias $new_name $old_name
$new_name = proc { |x, y| [x, y] }
ar = ["q", 2.5]
p $old_name.call(:sy, "st"), $old_name[[1], nil], $old_name.(1.5, 2), $old_name.call(*ar), $old_name&.call("a", 2)
alias $second $first
$second = lambda { |x, k: 4| [x, k] }
copy = $first
p copy.call("c", k: :d), copy.call([1])
