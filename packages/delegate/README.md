# delegate

`require "delegate"`: `Delegator`, `SimpleDelegator` and `DelegateClass` as a
superclass, from Ruby 4.0.9's bundled `delegate.rb` (0.6.1), with the changes
below. Each one is marked `# spinel:` in the source. Against ruby/spec
`library/delegate`, 9 of its 54 examples passed before `DelegateClass` was
supported. 23 were refused for `DelegateClass`, and most of the rest call
Kernel's reflection methods on a delegator.

Changes:

- `Delegator` includes `::Kernel` itself. 0.6.1 includes a `::Kernel.dup`
  with most of its methods undefined, a module computed at load time, and
  Spinel resolves mixins at compile time.
- `__raise__` is a private method of `Delegator`. 0.6.1 aliases it inside
  that Kernel copy.
- `target_respond_to?` asks the target's own `respond_to?`. 0.6.1 binds
  `Kernel#respond_to?` to a `BasicObject` target (`UnboundMethod#bind_call`).
- `method_missing` has no `Kernel.instance_method(m).bind_call(self, ...)`
  fallback, so a name the target lacks raises `NoMethodError`.
- No `ruby2_keywords` on `method_missing` or on `Delegator.delegating_block`.
- No `uplevel:` on the private-method `warn`, since Spinel keeps no caller
  locations.
- No `Delegator.public_api`, which 0.6.1 only records for `DelegateClass`.
- `hash` is the target's, as 0.6.1 forwards it (its Kernel copy has none).
- `methods` and `public_methods` add the delegator's own public methods
  (written out as a list) where 0.6.1 adds `super`, Kernel's. `protected_methods`
  is the target's. `private_methods` is defined on `Delegator`, as a list of
  its own private methods.
- `DelegateClass(Klass)` is the superclass expression
  `class Foo < DelegateClass(Klass)` with a constant `Klass`, which the
  compiler reads as `class Foo < Delegator::DelegateClassBase`. 0.6.1 builds
  a class that defines a method for each of `Klass`'s public methods by
  evaluating generated source (`class_eval` of a String). `DelegateClassBase`
  forwards them through `Delegator#method_missing`, with 0.6.1's
  `__getobj__` and `__setobj__`. A `super` in the subclass's method calls
  the target's method of the name. As a superclass with a block,
  `DelegateClass(Klass) do ... end` is refused, and elsewhere
  (`X = DelegateClass(Klass)`) it raises `NoMethodError` when it runs.

Known gaps:

- A delegator's target is a boxed value (`__getobj__` is dispatched through
  `Delegator`). Many builtin methods reached through it raise
  `NoMethodError`, with arguments and a block or with none:
  `SimpleDelegator.new([3, 1, 2]).max`, `first` on a `DelegateClass(Array)`,
  `key?(:a)` on a `DelegateClass(Hash)`. A target that is an object of the
  program has its methods forwarded, but not an `attr_reader`'s (`w.x` with
  the target's `attr_reader :x` raises `NoMethodError`).
- `to_s` and `inspect` are `Kernel`'s, so `puts`, interpolation and `p` show
  the delegator, where 0.6.1 forwards them to the target.
- `method(:name)` is not defined on a delegator, and `methods`,
  `public_methods` and `protected_methods` ask the boxed target, which
  raises `NoMethodError` (the gap above).
- The delegator's own part of `methods`, `public_methods` and
  `private_methods` is the written-out list above, so it leaves out the
  methods a `Delegator` subclass defines, which 0.6.1 gets from Kernel's.

Tests: `test/*.rb`, with snapshots from CRuby 4.0.9 run with
`--enable-frozen-string-literal`.
