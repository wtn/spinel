# A builtin call on a yield whose block at one site is a boxed value: two
# kinds, or a kind or nil. Each site prints its own kind's result.
def t_succ = yield.succ
p t_succ { 5 }
p t_succ { ARGV.empty? ? "az" : [] }
p t_succ { "by" if ARGV.empty? }

def t_slice = yield.slice!(1, 2)
p t_slice { +"abc" }
p t_slice { ["b", "a"] if ARGV.empty? }
p t_slice { ARGV.empty? ? [3, 1, 2] : nil }
p t_slice { ARGV.empty? ? "wxyz".dup : [1] }

def t_sort_bang = yield.sort!
p t_sort_bang { [3, 1, 2] }
p t_sort_bang { ["b", "a"] if ARGV.empty? }
p t_sort_bang { ARGV.empty? ? [2.5, 1.5] : 1 }

def t_reverse = yield.reverse
p t_reverse { [3, 1, 2] }
p t_reverse { "ab" if ARGV.empty? }
p t_reverse { ARGV.empty? ? ["b", "a"] : 1 }

def t_uniq = yield.uniq
p t_uniq { [3, 1, 3] }
p t_uniq { ["b", "a", "b"] if ARGV.empty? }
p t_uniq { ARGV.empty? ? [2.5, 2.5] : 1 }

def t_sort = yield.sort
p t_sort { [3, 1, 2] }
p t_sort { ["b", "a"] if ARGV.empty? }
p t_sort { ARGV.empty? ? [2.5, 1.5] : 1 }

def t_first = yield.first
p t_first { [3, 1, 2] }
p t_first { ["b", "a"] if ARGV.empty? }
p t_first { ARGV.empty? ? [2.5, 1.5] : 1 }

# the boxed value's kind lacks the method, or is nil
def t_succ_miss = yield.succ
p t_succ_miss { 5 }
p((t_succ_miss { ARGV.empty? ? [] : "az" } rescue $!.class))
p((t_succ_miss { "az" unless ARGV.empty? } rescue $!.class))

def t_sort_miss = yield.sort!
p t_sort_miss { [3, 1, 2] }
p((t_sort_miss { ARGV.empty? ? 1 : ["b", "a"] } rescue $!.class))
p((t_sort_miss { ["b", "a"] unless ARGV.empty? } rescue $!.class))
