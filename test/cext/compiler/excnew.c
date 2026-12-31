#include <ruby.h>
#include <ruby/encoding.h>
static VALUE counted(VALUE self, VALUE klass, VALUE s) { return rb_exc_new(klass, RSTRING_PTR(s), RSTRING_LEN(s)); }
static VALUE cstr(VALUE self, VALUE klass, VALUE s) { return rb_exc_new_cstr(klass, RSTRING_PTR(s)); }
static VALUE str(VALUE self, VALUE klass, VALUE s) { return rb_exc_new_str(klass, s); }
static VALUE raised(VALUE self, VALUE klass, VALUE s) { rb_raise(klass, "%s", RSTRING_PTR(s)); return Qnil; }
static VALUE enc_raised(VALUE self, VALUE klass, VALUE s) { rb_enc_raise(rb_utf8_encoding(), klass, "%s", RSTRING_PTR(s)); return Qnil; }
static VALUE load_error(VALUE self, VALUE klass, VALUE s) { rb_loaderror("%s", RSTRING_PTR(s)); return Qnil; }
void Init_excnew(void) {
    VALUE m = rb_define_module("ExcNew");
    rb_define_module_function(m, "counted", counted, 2);
    rb_define_module_function(m, "cstr", cstr, 2);
    rb_define_module_function(m, "str", str, 2);
    rb_define_module_function(m, "raised", raised, 2);
    rb_define_module_function(m, "enc_raised", enc_raised, 2);
    rb_define_module_function(m, "load_error", load_error, 2);
}
