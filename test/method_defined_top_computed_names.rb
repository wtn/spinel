def archive_top_private = :private

module Kernel
  def archive_kernel_public = :public
  private
  def archive_kernel_private = :private
end

top_name = [:archive_top_private, :absent][ARGV.size]
kernel_public = [:archive_kernel_public, :absent][ARGV.size]
kernel_private = [:archive_kernel_private, :absent][ARGV.size]

p Object.private_method_defined?(top_name)
p Object.public_method_defined?(top_name)
p Kernel.public_method_defined?(kernel_public)
p Kernel.private_method_defined?(kernel_private)
p Kernel.method_defined?(top_name)
