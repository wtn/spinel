require_relative "excnew"

class Plain < StandardError
end

def show(e) = p([e.class, e.message.b, e.message.bytesize])

["", "\0tail", "a\0b", "text", "é", "\xff".b, "".b, "".dup, "text".dup].each do |text|
  [RuntimeError, Plain].each do |klass|
    show ExcNew.counted(klass, text)
    show ExcNew.cstr(klass, text)
    show ExcNew.str(klass, text)
  end
end

["", "text"].each do |text|
  %i[raised enc_raised load_error].each do |name|
    begin
      case name
      when :raised then ExcNew.raised(Plain, text)
      when :enc_raised then ExcNew.enc_raised(Plain, text)
      else ExcNew.load_error(Plain, text)
      end
    rescue Plain, LoadError => e
      p [name, e.class, e.message]
    end
  end
end

begin
  raise ExcNew.counted(Plain, "\0a")
rescue => e
  p e.message.b
end
p ExcNew.counted(RuntimeError, "") == RuntimeError.new(""), ExcNew.counted(RuntimeError, "").inspect
kept = ExcNew.counted(RuntimeError, "é" * 40)
GC.start
p kept.message.bytesize, kept.message.force_encoding("UTF-8")
