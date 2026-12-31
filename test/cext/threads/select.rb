require_relative 'cxl_sample'
def pipe_written(pause)
  reader, writer = IO.pipe
  thread = Thread.new do
    sleep pause
    GC.start
    writer.write("x")
    writer.flush
  end
  [reader, writer, thread]
end
# the main thread waits for a byte that another thread writes
reader, _writer, thread = pipe_written(0.05)
p CxlSample.select_one(reader.fileno, 1, 10_000)
thread.join
# more waiting threads than workers, each started before its writer
pipes = Array.new(6) { IO.pipe }
waiters = pipes.map { |r, _| fd = r.fileno; Thread.new { CxlSample.select_one(fd, 1, 10_000) } }
sleep 0.05
writers = pipes.map { |_, w| Thread.new { sleep 0.05; GC.start; w.write("x"); w.flush } }
writers.each(&:join)
p waiters.map(&:value)
# a timeout, with and without a descriptor the scheduler can watch
quiet, _quiet_writer = IO.pipe
p CxlSample.select_one(quiet.fileno, 1, 20)
p CxlSample.select_one(quiet.fileno, 4, 20)
p CxlSample.select_one(quiet.fileno, 5, 20)
# an exception ends a wait, and the lock is usable again
[1, 4].each do |sets|
  thread = Thread.new do
    CxlSample.select_one(quiet.fileno, sets, 10_000)
  rescue RuntimeError => error
    error.message
  end
  sleep 0.05
  p thread.status
  thread.raise("stop #{sets}")
  p thread.value, CxlSample.serialized
end
# a close(2) by C code ends a wait on macOS, well before its timeout; Linux waits on
if RUBY_PLATFORM.include?("darwin")
  closed, _closed_writer = IO.pipe
  descriptor = closed.fileno
  started = Process.clock_gettime(Process::CLOCK_MONOTONIC)
  thread = Thread.new { CxlSample.select_one(descriptor, 1, 10_000) }
  sleep 0.05
  CxlSample.close_fd(descriptor)
  p thread.value, Process.clock_gettime(Process::CLOCK_MONOTONIC) - started < 0.9
  closed.autoclose = false
end
