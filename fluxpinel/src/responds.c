/* responds.c -- respond_to? on a builtin value, from the public methods of
   the builtin classes of CRuby (tools/responds_gen.rb writes the table).

   A row gives the own public instance methods of a class, the own public
   methods of its singleton class, its superclass and its ancestors. The
   lists are sorted for strcmp. The answer is the answer of CRuby, also
   for a method that Fluxpinel lacks: a call of it then shows as a gap. */

#include "fluxpinel.h"

typedef struct {
  const char *name;
  int is_module;
  const char *super;                /* the superclass, or NULL */
  const char *const *inst;          /* the own public instance methods */
  const char *const *sing;          /* the own public singleton methods */
  const char *const *feat_inst;     /* the instance methods a feature of the runtime adds */
  const char *const *feat_sing;     /* the singleton methods a feature adds */
  const char *const *anc;           /* the ancestors after the class */
  const int *inst_arity;            /* Method#arity of each name of inst, in its order */
  const char *const *inst_params;   /* its Method#parameters: "req opt:n rest" */
  const int *sing_arity;
  const char *const *sing_params;
} FxRespondRow;

#include "responds.inc"

static int fx_rs_in(const char *const *list, const char *mn);

/* Whether the own list of a row has mn: the methods of a feature count
   after a require of a feature (fx_feature_loaded). */
static int fx_rs_has(const char *const *list, const char *const *feat, const char *mn) {
  return fx_rs_in(list, mn) || (fx_feature_loaded && fx_rs_in(feat, mn));
}

#define FX_RS_NROWS ((int)(sizeof fx_rs_rows / sizeof fx_rs_rows[0]))

static const FxRespondRow *fx_rs_row(const char *name) {
  int lo = 0, hi = FX_RS_NROWS - 1;
  while (lo <= hi) {
    int mid = (lo + hi) / 2, c = strcmp(name, fx_rs_rows[mid].name);
    if (!c) return &fx_rs_rows[mid];
    if (c < 0) hi = mid - 1;
    else lo = mid + 1;
  }
  return NULL;
}

static int fx_rs_in(const char *const *list, const char *mn) {
  int n = 0;
  while (list[n]) n++;
  int lo = 0, hi = n - 1;
  while (lo <= hi) {
    int mid = (lo + hi) / 2, c = strcmp(mn, list[mid]);
    if (!c) return 1;
    if (c < 0) hi = mid - 1;
    else lo = mid + 1;
  }
  return 0;
}

/* Whether the builtin class cls has the public instance method mn of its
   own, not of an ancestor. */
static int fx_rs_class_own(const char *cls, const char *mn) {
  const FxRespondRow *row = fx_rs_row(cls);
  return row && fx_rs_has(row->inst, row->feat_inst, mn);
}

/* Whether an instance of the builtin class cls has the public method mn:
   of cls, or of an ancestor. */
static int fx_rs_instance(const char *cls, const char *mn) {
  const FxRespondRow *row = fx_rs_row(cls);
  if (!row) return 0;
  if (fx_rs_has(row->inst, row->feat_inst, mn)) return 1;
  for (int i = 0; row->anc[i]; i++) {
    const FxRespondRow *a = fx_rs_row(row->anc[i]);
    if (a && fx_rs_has(a->inst, a->feat_inst, mn)) return 1;
  }
  return 0;
}

/* The own public instance methods of the builtin class or module cls, as
   Symbols into a (fx_names_push); nothing for a class with no row. */
static void fx_rs_own_names(sp_PolyArray *a, const char *cls) {
  const FxRespondRow *row = fx_rs_row(cls);
  for (int i = 0; row && row->inst[i]; i++) fx_names_push(a, sp_sym_intern(row->inst[i]));
}

/* The own public singleton methods of cls (Integer.sqrt, File.open). */
static void fx_rs_singleton_names(sp_PolyArray *a, const char *cls) {
  const FxRespondRow *row = fx_rs_row(cls);
  for (int i = 0; row && row->sing[i]; i++) fx_names_push(a, sp_sym_intern(row->sing[i]));
}

/* Whether the builtin class cls has the public method mn of its own, not
   from an ancestor. */
static int fx_rs_own_of(const char *cls, const char *mn) {
  const FxRespondRow *row = fx_rs_row(cls);
  return row && fx_rs_has(row->inst, row->feat_inst, mn);
}

/* The class or module that owns the instance method mn of the builtin
   class cls in CRuby, by name: cls, or the first ancestor whose row has
   the method; Kernel for a private method of Kernel; cls when no row
   tells. A backtrace names a builtin method by its owner. */
static const char *fx_rs_owner(const char *cls, const char *mn) {
  const FxRespondRow *row = fx_rs_row(cls);
  if (row) {
    if (fx_rs_has(row->inst, row->feat_inst, mn)) return row->name;
    for (int i = 0; row->anc[i]; i++) {
      const FxRespondRow *a = fx_rs_row(row->anc[i]);
      if (a && fx_rs_has(a->inst, a->feat_inst, mn)) return a->name;
    }
  }
  return fx_kernel_private(mn) ? "Kernel" : cls;
}

/* The same for a method of the class itself (File.open): cls, or the
   first superclass whose row has the singleton method. */
static const char *fx_rs_sing_owner(const char *cls, const char *mn) {
  for (const FxRespondRow *row = fx_rs_row(cls); row; row = row->super ? fx_rs_row(row->super) : NULL)
    if (fx_rs_has(row->sing, row->feat_sing, mn)) return row->name;
  return cls;
}

/* The index of mn in a sorted list, or -1. */
static int fx_rs_index(const char *const *list, const char *mn) {
  int n = 0;
  while (list[n]) n++;
  int lo = 0, hi = n - 1;
  while (lo <= hi) {
    int mid = (lo + hi) / 2, c = strcmp(mn, list[mid]);
    if (!c) return mid;
    if (c < 0) hi = mid - 1;
    else lo = mid + 1;
  }
  return -1;
}

/* Method#arity and the parameters of the builtin method mn that an
   instance of the builtin class cls has (singleton 0), or that the class
   or module cls itself has (singleton 1): from the row of cls, else the
   first row of an ancestor (a superclass for a singleton method) that has
   the method. owner is the name of the class or module that has it, and
   own_sing_out is 1 when it is a singleton method of that class. 0 for no
   row. */
static int fx_rs_arity(const char *cls, const char *mn, int singleton, int *arity, const char **params,
                       const char **owner, int *own_sing_out) {
  const FxRespondRow *row = fx_rs_row(cls);
  if (!row) return 0;
  const FxRespondRow *rows[132];
  int n = 0;
  rows[n++] = row;
  if (singleton) {
    for (const FxRespondRow *r = row->super ? fx_rs_row(row->super) : NULL; r && n < 130;
         r = r->super ? fx_rs_row(r->super) : NULL)
      rows[n++] = r;
    rows[n++] = fx_rs_row(row->is_module ? "Module" : "Class");
  } else {
    for (int i = 0; row->anc[i] && n < 130; i++) rows[n++] = fx_rs_row(row->anc[i]);
  }
  for (int i = 0; i < n; i++) {
    const FxRespondRow *r = rows[i];
    if (!r) continue;
    int at = fx_rs_index(singleton && i < n - 1 ? r->sing : r->inst, mn);
    if (at < 0) continue;
    int own_sing = singleton && i < n - 1;
    *arity = (own_sing ? r->sing_arity : r->inst_arity)[at];
    *params = (own_sing ? r->sing_params : r->inst_params)[at];
    if (owner) *owner = r->name;
    if (own_sing_out) *own_sing_out = own_sing;
    return 1;
  }
  return 0;
}

/* The same, for the builtin class of r. */
static int fx_rs_own(sp_RbVal r, const char *mn) {
  return fx_rs_own_of(sp_poly_class_name(r), mn);
}

/* Whether the builtin class or module cls itself has the public method mn:
   a singleton method of it or of a superclass, or a method of Class (of
   Module for a module). */
static int fx_rs_singleton(const char *cls, const char *mn) {
  const FxRespondRow *row = fx_rs_row(cls);
  if (!row) return 0;
  int module = row->is_module;
  for (; row; row = row->super ? fx_rs_row(row->super) : NULL)
    if (fx_rs_has(row->sing, row->feat_sing, mn)) return 1;
  return fx_rs_instance(module ? "Module" : "Class", mn);
}

/* The nearest builtin class of c: c, or a superclass. */
static const FxClass *fx_rs_builtin_of(const FxClass *c) {
  while (c && c->cls_id >= 0) c = c->super;
  return c;
}

/* Whether the instances of k have the public method mn as a builtin method
   of CRuby, for method_defined?: of k itself when k is builtin and not
   inherit, else of the builtin modules that k includes and of its nearest
   builtin class. -1 when the table cannot tell (k has no row). */
static FX_ANC_FN int fx_rs_defined(const FxClass *k, const char *mn, int inherit) {
  /* a builtin class of the runtime has a negative id; a class of the
     kernel (0 and up) or of the walker (FX_CLS_BASE and up) has methods of
     its own, which the caller looks up first, and a builtin superclass */
  if (k->cls_id < 0) {
    const FxRespondRow *row = fx_rs_row(k->name);
    if (!row) return -1;
    return inherit ? fx_rs_instance(k->name, mn) : fx_rs_has(row->inst, row->feat_inst, mn);
  }
  if (!inherit) return 0;
  const FxClass *anc[128];
  int n = fx_ancestors(k, anc, 128);
  for (int i = 0; i < n; i++)
    if (anc[i]->cls_id < FX_CLS_BASE && anc[i]->is_module && fx_rs_instance(anc[i]->name, mn)) return 1;
  const FxClass *b = fx_rs_builtin_of(k);
  if (!b) return 0;
  return fx_rs_row(b->name) ? fx_rs_instance(b->name, mn) : -1;
}

/* The builtin module, extended into k or a superclass, whose public
   method mn a call on the class k finds; NULL when there is none. */
static FX_ANC_FN const FxClass *fx_rs_meta_module(const FxClass *k, const char *mn) {
  while (k && !k->meta) k = k->super;
  if (!k) return NULL;
  for (const FxEntry *e = k->meta->chain; e; e = fx_entry_up(e)) {
    if (e->bare) continue;
    const FxClass *a = e->mod;
    if (!a->singleton && !a->is_module) break;
    /* a singleton method of a builtin class of the chain comes first */
    if (a->attached && a->attached->cls_id < FX_CLS_BASE) {
      const FxRespondRow *row = fx_rs_row(a->attached->name);
      if (row && fx_rs_has(row->sing, row->feat_sing, mn)) return NULL;
    }
    if (a->cls_id < FX_CLS_BASE && a->is_module && fx_rs_instance(a->name, mn)) return a;
  }
  return NULL;
}

/* Whether r has the public method mn as a builtin method of CRuby. A
   method of the program is not here: fx_respond_to looks it up first. */
static FX_ANC_FN int fx_rs_responds(sp_RbVal r, const char *mn) {
  if (r.tag == SP_TAG_CLASS) {
    FxClass *k = fx_class_value(r);
    if (!k) return 0;
    if (fx_rs_meta_module(k, mn)) return 1;
    if (k->is_module && k->cls_id >= FX_CLS_BASE) return fx_rs_instance("Module", mn);
    const FxClass *b = fx_rs_builtin_of(k);
    return b ? fx_rs_singleton(b->name, mn) : fx_rs_instance("Class", mn);
  }
  const char *name = sp_poly_class_name(r);
  if (!fx_is_fx_object(r) && fx_rs_row(name)) return fx_rs_instance(name, mn);
  /* a value of a class of the program (an object, or an exception): the
     builtin modules that its class includes, then the nearest builtin
     superclass */
  const FxClass *anc[128];
  int n = fx_ancestors(fx_class_of(r), anc, 128);
  for (int i = 0; i < n; i++)
    if (anc[i]->cls_id < FX_CLS_BASE && anc[i]->is_module && fx_rs_instance(anc[i]->name, mn)) return 1;
  const FxClass *b = fx_rs_builtin_of(fx_class_of(r));
  return b && fx_rs_instance(b->name, mn);
}

/* Whether CRuby has the class Errno::name, on any system. */
static int fx_rs_errno_name(const char *name) { return fx_rs_in(fx_rs_errno_names, name); }

/* The names of the classes of Errno, as Symbols into a (Errno.constants). */
static void fx_rs_errno_names_push(sp_PolyArray *a) {
  for (int i = 0; fx_rs_errno_names[i]; i++) fx_names_push(a, sp_sym_intern(fx_rs_errno_names[i]));
}

/* Whether the table tells that CRuby gives r no public method mn. It cannot
   tell for a class with no row, and for a value or a class that an extend
   or a singleton class can give more methods. */
static int fx_rs_lacks(sp_RbVal r, const char *mn) {
  const FxClass *b;
  if (r.tag == SP_TAG_CLASS) {
    FxClass *k = fx_class_value(r);
    if (!k) return 0;
    b = k->is_module && k->cls_id >= FX_CLS_BASE ? NULL : fx_rs_builtin_of(k);
  } else if (fx_is_fx_object(r)) {
    b = fx_rs_builtin_of(fx_class_of(r));
  } else {
    if (!fx_rs_row(sp_poly_class_name(r))) return 0;
    b = NULL;
  }
  if ((b && !fx_rs_row(b->name)) || fx_singleton_of(r, 0)) return 0;
  return !fx_rs_responds(r, mn);
}

/* Whether CRuby can have the method mn on r: a public builtin method, a
   private method of Kernel, or any method after a require of a feature
   or of a value whose class has no row (the table cannot tell). A miss of
   such a method is a gap of Fluxpinel, not NoMethodError. */
static int fx_rs_known(sp_RbVal r, const char *mn) {
  if (fx_feature_loaded || fx_kernel_private(mn) || fx_rs_responds(r, mn)) return 1;
  return r.tag != SP_TAG_CLASS && !fx_is_fx_object(r) && !fx_rs_row(sp_poly_class_name(r));
}
