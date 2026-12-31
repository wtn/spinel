#include <ruby.h>

static VALUE ran = Qfalse;

static VALUE call(VALUE v) { return rb_funcall(v, rb_intern("call"), 0); }
static VALUE handled(VALUE arg, VALUE error) { (void)arg; (void)error; return ID2SYM(rb_intern("rescued")); }
static VALUE mark(VALUE arg) { (void)arg; ran = Qtrue; return Qnil; }

static VALUE rescue(VALUE self, VALUE v) { return rb_rescue(call, v, handled, Qnil); }
static VALUE rescue2(VALUE self, VALUE v) { return rb_rescue2(call, v, handled, Qnil, rb_eStandardError, (VALUE)0); }
static VALUE ensure(VALUE self, VALUE v) { return rb_ensure(call, v, mark, Qnil); }
static VALUE ensured(VALUE self) { VALUE was = ran; ran = Qfalse; return was; }
/* the state of rb_protect, then the jump goes on */
static VALUE passes(VALUE self, VALUE v, VALUE log) {
    int state = 0;
    VALUE result = rb_protect(call, v, &state);
    if (state) {
        rb_funcall(log, rb_intern("<<"), 1, INT2NUM(state));
        rb_jump_tag(state);
    }
    return result;
}
/* the jump ends here */
static VALUE stops(VALUE self, VALUE v) {
    int state = 0;
    VALUE result = rb_protect(call, v, &state);
    return state ? INT2NUM(state) : result;
}

void Init_throwthrough(void) {
    VALUE m = rb_define_module("Through");
    rb_define_module_function(m, "rescue_", rescue, 1);
    rb_define_module_function(m, "rescue2", rescue2, 1);
    rb_define_module_function(m, "ensure_", ensure, 1);
    rb_define_module_function(m, "ensured", ensured, 0);
    rb_define_module_function(m, "passes", passes, 2);
    rb_define_module_function(m, "stops", stops, 1);
}
