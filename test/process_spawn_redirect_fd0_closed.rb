# spinel: not-cruby -- closes descriptor 0 through the FFI, as IO#close leaves it open
require "tmpdir"

module CStdio
  ffi_func :close, [:int], :int
end

path = File.join(Dir.tmpdir, "spinel_redir_fd0_#{Process.pid}")
begin
  CStdio.close(0)
  f0 = File.open("/dev/null")
  fd0_was_closed = (f0.fileno == 0)
  CStdio.close(f0.fileno)
  raise "fd 0 was not reclaimed; the err: :in case was skipped" unless fd0_was_closed

  begin
    pid = Process.spawn("sh", "-c", "echo hi >&1; echo boom >&2", out: path, err: :in)
    Process.wait(pid)
    p [:fd0_closed_err_in, :accepted]
  rescue Errno::EBADF
    p [:fd0_closed_err_in, :ebadf]
  end

  pid = Process.spawn("sh", "-c", "echo hi >&1", out: path)
  Process.wait(pid)
  p [:fd0_out_only, File.read(path)]
ensure
  File.delete(path) if File.exist?(path)
end
