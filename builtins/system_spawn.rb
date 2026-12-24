# Kernel#system with an options Hash (out:, err:, in:, chdir:, exception:, ...)
# or an environment Hash, spliced by the parser for a program that calls
# system: CRuby's rb_f_system is a spawn and a wait, so it is written as one
# here, over Process.spawn, which already takes those options. The analysis
# renames such a call to this method (desugar_system_options); a system call
# with neither keeps the direct path. As CRuby: true for an exit status of
# zero, false for another, nil when the command cannot run; `exception: true`
# raises the spawn's Errno instead of nil and a RuntimeError for a failed
# status.
def __sp_system_spawn(*args)
  # (with no options Hash the call is the plain system, whose errors are CRuby's: a splat call's last variable may hold
  # any object. The last argument stays apart from the splat, as the call had it; a variable there would be lowered
  # again)
  return system(*args[0...-1], args[-1]) unless args.size >= 2 && args.last.is_a?(Hash)
  opts = args.pop.dup
  # (a second Hash after the environment is no command)
  raise TypeError, "no implicit conversion of Hash into String" if args[0].is_a?(Hash) && args[1].is_a?(Hash)
  opts.each_key do |k|
    next unless k.is_a?(Symbol)
    next if %i[in out err pgroup new_pgroup umask unsetenv_others close_others chdir uid gid exception].include?(k)
    raise ArgumentError, "wrong exec option symbol: #{k}" unless k.to_s.start_with?("rlimit_")
  end
  raise_on = opts.delete(:exception)
  pid = begin
    Process.spawn(*args, opts)
  rescue SystemCallError => e
    raise e if raise_on
    return nil
  end
  Process.wait(pid)
  st = $?
  if raise_on && !st.success?
    cmd = args.first.is_a?(Hash) ? args[1] : args.first
    cmd = cmd[0] if cmd.is_a?(Array)
    reason = if st.exitstatus
      "exit #{st.exitstatus}"
    elsif st.termsig
      sig = Signal.signame(st.termsig)
      core = st.coredump? ? " (core dumped)" : ""
      sig ? "SIG#{sig} (signal #{st.termsig})#{core}" : "signal #{st.termsig}#{core}"
    else
      st.to_s
    end
    raise RuntimeError, "Command failed with #{reason}: #{cmd}"
  end
  st.success?
end
