# file_test.rb -- FileTest, the predicates of File as functions of a module
module FileTest
  %i[
    blockdev? chardev? directory? empty? executable? executable_real? exist?
    file? grpowned? identical? owned? pipe? readable? readable_real? setgid?
    setuid? size size? socket? sticky? symlink? world_readable?
    world_writable? writable? writable_real? zero?
  ].each do |name|
    define_method(name) { |*files| File.public_send(name, *files) }
    module_function name
  end
end
