#include <ruby.h>

static VALUE string(VALUE self, VALUE v) { (void)self; return StringValue(v); }
static VALUE checked(VALUE self, VALUE v) { (void)self; return rb_check_string_type(v); }
static VALUE integer(VALUE self, VALUE v) { (void)self; return rb_Integer(v); }
static VALUE floating(VALUE self, VALUE v) { (void)self; return rb_Float(v); }
static VALUE public_only(VALUE self, VALUE v) {
    (void)self;
    return rb_respond_to(v, rb_intern("to_str")) ? Qtrue : Qfalse;
}
static VALUE all(VALUE self, VALUE v, VALUE hidden) {
    (void)self;
    return rb_obj_respond_to(v, rb_intern("to_str"), RTEST(hidden)) ? Qtrue : Qfalse;
}

void Init_responds(void) {
    VALUE m = rb_define_module("Responds");
    rb_define_module_function(m, "string", string, 1);
    rb_define_module_function(m, "checked", checked, 1);
    rb_define_module_function(m, "integer", integer, 1);
    rb_define_module_function(m, "floating", floating, 1);
    rb_define_module_function(m, "public_only", public_only, 1);
    rb_define_module_function(m, "all", all, 2);
}
