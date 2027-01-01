#include <ruby.h>
static VALUE integer(VALUE self, VALUE v) { (void)self; return rb_Integer(v); }
static VALUE floating(VALUE self, VALUE v) { (void)self; return rb_Float(v); }
void Init_kinds(void) {
    VALUE m = rb_define_module("Kinds");
    rb_define_module_function(m, "integer", integer, 1);
    rb_define_module_function(m, "floating", floating, 1);
}
