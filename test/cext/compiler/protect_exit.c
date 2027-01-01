#include <ruby.h>
static VALUE step(VALUE v) { return rb_funcall(v, rb_intern("call"), 0); }
static VALUE each(VALUE v) { return rb_yield(v); }
static VALUE note(VALUE list) { rb_ary_push(list, ID2SYM(rb_intern("ensure"))); return Qnil; }
static VALUE handler(VALUE v, VALUE error) { (void)error; return v; }
static VALUE swallow(VALUE self, VALUE v) {
    int state;
    (void)self;
    rb_protect(step, v, &state);
    rb_set_errinfo(Qnil);
    return INT2NUM(state);
}
static VALUE again(VALUE self, VALUE v) { swallow(self, v); return step(v); }
static VALUE pass(VALUE self, VALUE v, VALUE list) {
    int state;
    (void)self;
    VALUE result = rb_protect(step, v, &state);
    rb_ary_push(list, INT2NUM(state));
    if (state) rb_jump_tag(state);
    return result;
}
static VALUE between(VALUE self, VALUE v, VALUE other) {
    int state;
    (void)self;
    VALUE result = rb_protect(each, v, &state);
    step(other);
    rb_gc_start();
    if (state) rb_jump_tag(state);
    return result;
}
static VALUE ensured(VALUE self, VALUE v, VALUE list) { (void)self; return rb_ensure(step, v, note, list); }
static VALUE ensured_call(VALUE self, VALUE v, VALUE last) { (void)self; return rb_ensure(step, v, step, last); }
static VALUE rescued(VALUE self, VALUE v) { (void)self; return rb_rescue(step, v, handler, ID2SYM(rb_intern("rescued"))); }
static VALUE rescued2(VALUE self, VALUE v) {
    (void)self;
    return rb_rescue2(step, v, handler, ID2SYM(rb_intern("rescued")), rb_eException, (VALUE)0);
}
static VALUE yielded(VALUE self, VALUE v, VALUE list) { (void)self; return rb_ensure(each, v, note, list); }
void Init_protect_exit(void) {
    VALUE m = rb_define_module("ProtectExit");
    rb_define_module_function(m, "swallow", swallow, 1);
    rb_define_module_function(m, "again", again, 1);
    rb_define_module_function(m, "pass", pass, 2);
    rb_define_module_function(m, "between", between, 2);
    rb_define_module_function(m, "ensured", ensured, 2);
    rb_define_module_function(m, "ensured_call", ensured_call, 2);
    rb_define_module_function(m, "rescued", rescued, 1);
    rb_define_module_function(m, "rescued2", rescued2, 1);
    rb_define_module_function(m, "yielded", yielded, 2);
}
