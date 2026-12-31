# lazy.rb -- Enumerator::Lazy in Ruby.
#
# spinel compiles a chain of lazy calls to one loop and has no Lazy object
# in its runtime, so Fluxpinel has its own. The first read of the constant
# Enumerator::Lazy loads this file (src/global.c). `lazy` of an Array, a
# Hash, a Range, an Enumerator, a Struct and an Enumerable object makes
# `Enumerator::Lazy.new(self)` (src/builtin.c).
#
# A Lazy holds a source and the makers of its stages. A call of each makes
# the stages, calls each of the source, and passes a value through the
# stages to the block. A stage answers the value for the next stage, SKIP
# for no value, or a Many of several values. A stage that has all the
# values it wants sets the stop flag, st[0]: each then leaves the source,
# after the block got the last value. st[1] is set while the value is an
# Array of the values of one step (`yield 1, 2`): map and its kin call their
# block with each as an argument, and the others with the Array.
#
# The methods of Enumerable that this file does not write (sum, sort,
# count ...) make the Array of all the values first (fx_enum_core of
# src/iter.c).

class Enumerator
  class Lazy < Enumerator
    SKIP = Object.new
    Many = Struct.new(:vals)
    Pack = Struct.new(:vals)

    # What the block of Lazy.new(source) { |yielder, *values| } writes to.
    class Yielder
      attr_reader :vals

      def initialize
        @vals = []
      end

      def <<(v)
        @vals << v
        self
      end

      def yield(*vs)
        @vals << (vs.size > 1 ? Pack.new(vs) : vs[0])
        nil
      end

      def to_proc
        method(:yield).to_proc
      end
    end

    # The slices of each_slice(n) as a source.
    class Slices
      def initialize(lazy, n)
        @lazy = lazy
        @n = n
      end

      def each
        buf = []
        @lazy.each do |*vs|
          v = vs.size > 1 ? vs : vs[0]
          buf << v
          if buf.size == @n
            yield buf
            buf = []
          end
        end
        yield buf unless buf.empty?
        @lazy
      end
    end

    # The windows of each_cons(n) as a source.
    class Windows
      def initialize(lazy, n)
        @lazy = lazy
        @n = n
      end

      def each
        buf = []
        @lazy.each do |*vs|
          v = vs.size > 1 ? vs : vs[0]
          buf << v
          buf.shift if buf.size > @n
          yield buf.dup if buf.size == @n
        end
        @lazy
      end
    end

    # The runs of chunk_while and slice_when as a source: a new run starts
    # where cut answers true for two neighbors.
    class Runs
      def initialize(lazy, cut)
        @lazy = lazy
        @cut = cut
      end

      def each
        run = nil
        prev = nil
        @lazy.each do |*vs|
          v = vs.size > 1 ? vs : vs[0]
          if run.nil?
            run = [v]
          elsif @cut.call(prev, v)
            yield run
            run = [v]
          else
            run << v
          end
          prev = v
        end
        yield run if run
        nil
      end
    end

    # The runs of slice_before and slice_after as a source: hit answers true
    # for a value that starts a run, or that ends one with after.
    class Cuts
      def initialize(lazy, after, hit)
        @lazy = lazy
        @after = after
        @hit = hit
      end

      def each
        run = nil
        @lazy.each do |*vs|
          v = vs.size > 1 ? vs : vs[0]
          hit = @hit.call(v)
          if run && hit && !@after
            yield run
            run = nil
          end
          run ? run << v : run = [v]
          if hit && @after
            yield run
            run = nil
          end
        end
        yield run if run
        nil
      end
    end

    # The pairs of chunk as a source: a key and the values in a row that key
    # answers it for.
    class Chunks
      def initialize(lazy, key)
        @lazy = lazy
        @key = key
      end

      def each
        run = nil
        last = nil
        @lazy.each do |*vs|
          v = vs.size > 1 ? vs : vs[0]
          k = @key.call(v)
          if run && (k.equal?(last) || k == last) && k != :_alone
            run << v
            next
          end
          yield [last, run] if run
          run = nil
          next if k.nil? || k == :_separator
          if k.is_a?(Symbol) && k != :_alone && k.start_with?("_")
            raise "symbols beginning with an underscore are reserved"
          end
          last = k
          run = [v]
        end
        yield [last, run] if run
        nil
      end
    end

    # What to_enum(meth, *args) { size } calls, as a source.
    class Call
      def initialize(lazy, meth, args, kw, size)
        @lazy = lazy
        @meth = meth
        @args = args
        @kw = kw
        @size = size
      end

      def each(&b)
        @kw.empty? ? @lazy.__send__(@meth, *@args, &b) : @lazy.__send__(@meth, *@args, **@kw, &b)
      end

      def size
        @size&.call(*@args)
      end
    end

    # The values of each_with_object(memo) as a source, each with memo.
    class Memo
      def initialize(lazy, memo)
        @lazy = lazy
        @memo = memo
      end

      def each
        @lazy.each { |*vs| yield(vs.size > 1 ? vs : vs[0], @memo) }
        @memo
      end
    end

    def initialize(source = nil, size = nil, &blk)
      raise ArgumentError, "tried to call lazy new without a block" if !blk && !source.respond_to?(:each)
      @__fx_source = source
      @__fx_makers = []
      @__fx_parent = nil
      @__fx_label = nil
      @__fx_args = []
      @__fx_size = size
      @__fx_sized = !size.nil?
      return unless blk
      @__fx_spread = true
      @__fx_makers = [lambda do |st|
        lambda do |v|
          y = Yielder.new
          st[1] ? blk.call(y, *v) : blk.call(y, v)
          y.vals.empty? ? SKIP : Many.new(y.vals)
        end
      end]
    end

    # A Lazy of this one and one more stage. size is :same for a stage that
    # keeps the count of the values, nil for one that does not, or a Proc
    # that makes the count from the count before.
    def __fx_stage(label, args, size, &maker)
      nxt = Lazy.allocate
      nxt.__fx_set(@__fx_source, @__fx_makers + [maker], self, label, args, size)
      nxt
    end

    # A Lazy on a new source (the slices, the windows, the runs of this one).
    # size is as in __fx_stage, or :source for the size of the source.
    def __fx_resource(source, label, args, size = nil)
      nxt = Lazy.allocate
      nxt.__fx_set(source, [], self, label, args, size)
      nxt
    end

    def __fx_set(source, makers, parent, label, args, size)
      @__fx_source = source
      @__fx_makers = makers
      @__fx_parent = parent
      @__fx_label = label
      @__fx_args = args
      @__fx_size = size
      @__fx_sized = false
    end

    # With a block and no stage, each answers what each of the source
    # answers; with a stage it answers nil, as CRuby does.
    def each(&blk)
      return self unless blk
      return @__fx_source.each(&blk) if @__fx_makers.empty?
      st = [false, false]
      stages = @__fx_makers.map { |m| m.call(st) }
      return nil if st[0]
      @__fx_source.each do |*xs|
        st[1] = xs.size > 1
        __fx_push(stages, 0, st[1] ? xs : xs[0], blk, st)
        break if st[0]
      end
      nil
    end

    def __fx_push(stages, i, v, blk, st)
      n = stages.size
      while i < n
        v = stages[i].call(v)
        return if v.equal?(SKIP)
        if v.is_a?(Many)
          v.vals.each do |w|
            st[1] = w.is_a?(Pack)
            __fx_push(stages, i + 1, st[1] ? w.vals : w, blk, st)
            break if st[0]
          end
          return
        end
        i += 1
      end
      st[1] && @__fx_spread ? blk.call(*v) : blk.call(v)
    end

    # Calls b with the value v, or with the values of a step as arguments.
    # What b answers is one value.
    def __fx_step(b, v, st)
      return b.call(v) unless st[1]
      st[1] = false
      b.call(*v)
    end

    # ---- the stages ----

    def map(&b)
      raise ArgumentError, "tried to call lazy map without a block" unless b
      __fx_stage(:map, [], :same) { |st| ->(v) { st[1] ? (st[1] = false; b.call(*v)) : b.call(v) } }
    end
    alias collect map

    def select(&b)
      raise ArgumentError, "tried to call lazy select without a block" unless b
      __fx_stage(:select, [], nil) { |_| ->(v) { b.call(v) ? v : SKIP } }
    end
    alias filter select
    alias find_all select

    def reject(&b)
      raise ArgumentError, "tried to call lazy reject without a block" unless b
      __fx_stage(:reject, [], nil) { |_| ->(v) { b.call(v) ? SKIP : v } }
    end

    def filter_map(&b)
      raise ArgumentError, "tried to call lazy filter_map without a block" unless b
      __fx_stage(:filter_map, [], nil) { |st| ->(v) { __fx_step(b, v, st) || SKIP } }
    end

    def flat_map(&b)
      raise ArgumentError, "tried to call lazy flat_map without a block" unless b
      __fx_stage(:flat_map, [], nil) do |st|
        lambda do |v|
          r = __fx_step(b, v, st)
          if r.is_a?(Array) then Many.new(r)
          elsif r.is_a?(Lazy) then Many.new(r.force)
          elsif r.respond_to?(:to_ary)
            a = r.to_ary
            unless a.nil? || a.is_a?(Array)
              raise TypeError, "can't convert #{r.class} to Array (#{r.class}#to_ary gives #{a.class})"
            end
            a ? Many.new(a) : r
          elsif r.respond_to?(:force) && r.respond_to?(:each) then Many.new(r.force)
          else r
          end
        end
      end
    end
    alias collect_concat flat_map

    def take_while(&b)
      raise ArgumentError, "tried to call lazy take_while without a block" unless b
      __fx_stage(:take_while, [], nil) do |st|
        lambda do |v|
          next v if st[1] ? b.call(*v) : b.call(v)
          st[0] = true
          SKIP
        end
      end
    end

    def drop_while(&b)
      raise ArgumentError, "tried to call lazy drop_while without a block" unless b
      __fx_stage(:drop_while, [], nil) do |st|
        dropping = true
        ->(v) { dropping &&= st[1] ? b.call(*v) : b.call(v); dropping ? SKIP : v }
      end
    end

    def take(n)
      raise ArgumentError, "attempt to take negative size" if n < 0
      __fx_stage(:take, [n], ->(s) { s < n ? s : n }) do |stop|
        left = n
        stop[0] = true if left == 0
        lambda do |v|
          left -= 1
          stop[0] = true if left <= 0
          v
        end
      end
    end

    def drop(n)
      raise ArgumentError, "attempt to drop negative size" if n < 0
      __fx_stage(:drop, [n], ->(s) { s > n ? s - n : 0 }) do |_|
        left = n
        ->(v) { left > 0 ? (left -= 1; SKIP) : v }
      end
    end

    def with_index(offset = 0, &b)
      offset ||= 0
      __fx_stage(:with_index, offset == 0 ? [] : [offset], :same) do |st|
        i = offset - 1
        if b then ->(v) { st[1] = false; b.call(v, i += 1); v }
        else ->(v) { st[1] = true; [v, i += 1] }
        end
      end
    end

    def each_with_index(&b)
      __fx_stage(:each_with_index, [], :same) do |st|
        i = -1
        if b then ->(v) { st[1] = false; b.call(v, i += 1); v }
        else ->(v) { st[1] = true; [v, i += 1] }
        end
      end
    end

    def compact
      __fx_stage(:compact, [], nil) { |_| ->(v) { v.nil? ? SKIP : v } }
    end

    def uniq(&b)
      __fx_stage(:uniq, [], nil) do |_|
        seen = {}
        lambda do |v|
          k = b ? b.call(v) : v
          next SKIP if seen.key?(k)
          seen[k] = true
          v
        end
      end
    end

    def grep(pat, &b)
      __fx_stage(:grep, [pat], nil) { |st| ->(v) { pat === v ? (b ? (st[1] = false; b.call(v)) : v) : SKIP } }
    end

    def grep_v(pat, &b)
      __fx_stage(:grep_v, [pat], nil) { |st| ->(v) { pat === v ? SKIP : (b ? (st[1] = false; b.call(v)) : v) } }
    end

    def zip(*others, &b)
      return to_a.zip(*others, &b) if b
      __fx_stage(:zip, others, :same) do |_|
        i = -1
        ext = others.map { |o| o.is_a?(Array) ? o : o.to_enum }
        lambda do |v|
          i += 1
          rest = ext.map do |o|
            if o.is_a?(Array) then o[i]
            else
              begin
                o.next
              rescue StopIteration
                nil
              end
            end
          end
          [v, *rest]
        end
      end
    end

    # n as an Integer. Array#first raises the TypeError of a value that is none.
    def __fx_int(n)
      return n if n.is_a?(Integer)
      n.respond_to?(:to_int) ? n.to_int : [].first(n)
    end

    def each_slice(n, &b)
      n = __fx_int(n)
      raise ArgumentError, "invalid slice size" if n <= 0
      slices = Slices.new(self, n)
      return __fx_resource(slices, :each_slice, [n], ->(s) { (s + n - 1) / n }) unless b
      slices.each(&b)
      self
    end

    def each_cons(n, &b)
      n = __fx_int(n)
      raise ArgumentError, "invalid size" if n <= 0
      windows = Windows.new(self, n)
      return __fx_resource(windows, :each_cons, [n], ->(s) { s < n ? 0 : s - n + 1 }) unless b
      windows.each(&b)
      self
    end

    def chunk(&b)
      return to_enum(:chunk) { size } unless b
      __fx_resource(Chunks.new(self, b), :chunk, [])
    end

    def slice_before(*pat, &b)
      raise ArgumentError, "wrong number of arguments (given #{pat.size}, expected 0)" if b && !pat.empty?
      __fx_resource(Cuts.new(self, false, __fx_hit(pat, b)), :slice_before, pat)
    end

    def slice_after(*pat, &b)
      __fx_resource(Cuts.new(self, true, __fx_hit(pat, b)), :slice_after, pat)
    end

    def __fx_hit(pat, b)
      if b
        raise ArgumentError, "both pattern and block are given" unless pat.empty?
        return b
      end
      raise ArgumentError, "wrong number of arguments (given #{pat.size}, expected 1)" if pat.size != 1
      ->(v) { pat[0] === v }
    end

    def each_with_object(memo, &b)
      source = Memo.new(self, memo)
      b ? source.each(&b) : __fx_resource(source, :each_with_object, [memo], :same)
    end

    def with_object(memo, &b)
      source = Memo.new(self, memo)
      b ? source.each(&b) : __fx_resource(source, :with_object, [memo], :same)
    end

    def +(other)
      Lazy.new(Chain.new(self, other))
    end

    def to_enum(meth = :each, *args, **kw, &size)
      __fx_resource(Call.new(self, meth, args, kw, size), meth, args, :source)
    end
    alias enum_for to_enum

    def chunk_while(&b)
      raise ArgumentError, "tried to create Proc object without a block" unless b
      __fx_resource(Runs.new(self, ->(x, y) { !b.call(x, y) }), :chunk_while, [])
    end

    def slice_when(&b)
      raise ArgumentError, "tried to create Proc object without a block" unless b
      __fx_resource(Runs.new(self, b), :slice_when, [])
    end

    # ---- the ends of a chain ----

    def first(*args)
      raise ArgumentError, "wrong number of arguments (given #{args.size}, expected 0..1)" if args.size > 1
      if args.empty?
        each { |*vs| return vs.size > 1 ? vs : vs[0] }
        return nil
      end
      n = args[0]
      raise ArgumentError, "attempt to take negative size" if n < 0
      out = []
      return out if n == 0
      each do |*vs|
        v = vs.size > 1 ? vs : vs[0]
        out << v
        break if out.size >= n
      end
      out
    end

    def to_a
      out = []
      each { |*vs| out << (vs.size > 1 ? vs : vs[0]) }
      out
    end
    alias force to_a
    alias entries to_a

    def include?(x)
      each { |*vs| return true if (vs.size > 1 ? vs : vs[0]) == x }
      false
    end
    alias member? include?

    def lazy
      self
    end

    def eager
      lz = self
      Enumerator.new(-> { lz.size }) { |y| lz.each { |*vs| y.yield(*vs) } }
    end

    def size
      return @__fx_size if @__fx_sized
      return @__fx_makers.empty? ? __fx_source_size : nil unless @__fx_parent
      return @__fx_source.size if @__fx_size == :source
      return nil if @__fx_size.nil?
      s = @__fx_parent.size
      return nil if s.nil?
      @__fx_size == :same ? s : @__fx_size.call(s)
    end

    # The size of the source: Infinity for a Range of Integers with no end,
    # nil for a source that does not know its size.
    def __fx_source_size
      s = @__fx_source
      if s.is_a?(Range)
        return nil unless s.begin.is_a?(Integer)
        e = s.end
        return Float::INFINITY if e.nil? || (e.is_a?(Float) && e.infinite? == 1)
      end
      return nil unless s.respond_to?(:size)
      begin
        s.size
      rescue NoMethodError
        nil
      end
    end

    def __fx_external
      lz = self
      @__fx_external ||= Enumerator.new { |y| lz.each { |*vs| y.yield(*vs) } }
    end

    def next
      __fx_external.next
    end

    def peek
      __fx_external.peek
    end

    def next_values
      __fx_external.next_values
    end

    def peek_values
      __fx_external.peek_values
    end

    def rewind
      @__fx_external = nil
      self
    end

    def inspect
      return "#<Enumerator::Lazy: #{@__fx_source.inspect}>" unless @__fx_parent
      args = @__fx_args.empty? ? "" : "(#{@__fx_args.map(&:inspect).join(', ')})"
      "#<Enumerator::Lazy: #{@__fx_parent.inspect}:#{@__fx_label}#{args}>"
    end
    alias to_s inspect
  end
end
