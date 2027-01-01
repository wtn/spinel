#include <ruby.h>

#define FORMATS_VERSION 1.8.1
#define FORMATS_VERSION_STRING STRINGIZE(FORMATS_VERSION)

static rb_block_call_func collect;

static VALUE fail_with(VALUE self, VALUE value) {
    (void)self;
    rb_raise(rb_eTypeError, "%s() returned %"PRIsVALUE" (must be Array[%d]): %+"PRIsVALUE"",
             "next_token", rb_obj_class(value), 2, value);
    return Qnil;
}
static VALUE collect(RB_BLOCK_CALL_FUNC_ARGLIST(item, seen)) {
    rb_ary_push(seen, item);
    return Qnil;
}
static VALUE items(VALUE self, VALUE receiver) {
    (void)self;
    VALUE seen = rb_ary_new();
    rb_block_call(receiver, rb_intern("each"), 0, NULL, collect, seen);
    return seen;
}
static VALUE sizes(VALUE self) {
    (void)self;
    size_t size = 42;
    ptrdiff_t distance = -7;
    return rb_sprintf("%" PRIuSIZE " %" PRIdSIZE " %" PRIxSIZE " %" PRIdPTRDIFF " %" PRIXPTRDIFF,
                      size, (ssize_t)-2, size, distance, size);
}
static VALUE to_text(VALUE self, VALUE value) { (void)self; return rb_sprintf("<%"PRIsVALUE">", value); }
static VALUE inspected(VALUE self, VALUE value) { (void)self; return rb_sprintf("<%+"PRIsVALUE">", value); }
static VALUE raised(VALUE self, VALUE value) { (void)self; rb_raise(rb_eArgError, "bad %"PRIsVALUE"", value); return Qnil; }
static VALUE symbol(VALUE self, VALUE value) { (void)self; return rb_to_symbol(value); }
void Init_formats(void) {
    VALUE mod = rb_define_module("CextFormats");
    rb_define_module_function(mod, "to_text", to_text, 1);
    rb_define_module_function(mod, "inspected", inspected, 1);
    rb_define_module_function(mod, "raised", raised, 1);
    rb_define_module_function(mod, "symbol", symbol, 1);
    rb_define_module_function(mod, "sizes", sizes, 0);
    rb_define_module_function(mod, "fail_with", fail_with, 1);
    rb_define_module_function(mod, "items", items, 1);
    rb_define_const(mod, "VERSION", rb_str_freeze(rb_str_new_cstr(FORMATS_VERSION_STRING)));
}
