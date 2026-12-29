# Reopening Integer, Float, or a user class across require_relative with a
# later conditional def resolves each call to the version active at that point.
require_relative "reopen_cond_load_order/a"
p [:after_a, 1.stamp, 1.stamp_t, 1.5.ftag, Foo.new.stamp]
require_relative "reopen_cond_load_order/b"
p [:after_b, 1.stamp, 1.stamp_t, 1.5.ftag, Foo.new.stamp]
