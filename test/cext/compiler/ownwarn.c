#include <ruby.h>
static VALUE w(VALUE self, VALUE s) { rb_warn("%s", StringValueCStr(s)); return Qnil; }
static VALUE v(VALUE self, VALUE s) { rb_warning("%s", StringValueCStr(s)); return Qnil; }
static VALUE cw(VALUE self, VALUE s) { rb_category_warn(RB_WARN_CATEGORY_DEPRECATED, "%s", StringValueCStr(s)); return Qnil; }
static VALUE cv(VALUE self, VALUE s) { rb_category_warning(RB_WARN_CATEGORY_EXPERIMENTAL, "%s", StringValueCStr(s)); return Qnil; }
static VALUE nw(VALUE self, VALUE s) { rb_category_warn(RB_WARN_CATEGORY_NONE, "%s", StringValueCStr(s)); return Qnil; }
void Init_ownwarn(void) {
    VALUE m = rb_define_module("OwnWarn");
    rb_define_module_function(m, "warn", w, 1);
    rb_define_module_function(m, "warning", v, 1);
    rb_define_module_function(m, "category_warn", cw, 1);
    rb_define_module_function(m, "category_warning", cv, 1);
    rb_define_module_function(m, "none_warn", nw, 1);
}
