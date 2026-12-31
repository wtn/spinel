#include <ruby.h>

#include <ruby/thread.h>

static VALUE ready(VALUE self, VALUE reader, VALUE writer) {
    (void)self;
    int r = NUM2INT(reader), w = NUM2INT(writer);
    rb_fdset_t reading, writing, except;
    struct timeval timeout = {0, 10000};
    rb_fd_init(&reading);
    rb_fd_init(&writing);
    rb_fd_init(&except);
    rb_fd_set(r, &except);
    int alone = rb_thread_fd_select(r + 1, NULL, NULL, &except, &timeout);
    rb_fd_set(r, &reading);
    rb_fd_set(w, &writing);
    rb_fd_set(r, &except);
    int n = rb_thread_fd_select((r > w ? r : w) + 1, &reading, &writing, &except, &timeout);
    VALUE out = rb_ary_new_from_args(5, INT2NUM(alone), INT2NUM(n), rb_fd_isset(r, &reading) ? Qtrue : Qfalse,
                                     rb_fd_isset(w, &writing) ? Qtrue : Qfalse,
                                     rb_fd_isset(r, &except) ? Qtrue : Qfalse);
    rb_fd_term(&reading);
    rb_fd_term(&writing);
    rb_fd_term(&except);
    return out;
}

void Init_except(void) {
    VALUE m = rb_define_module("Except");
    rb_define_module_function(m, "ready", ready, 2);
}
