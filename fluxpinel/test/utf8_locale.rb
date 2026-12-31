# utf8_locale.rb -- give the runner that requires this file, and the CRuby
# that it runs, a UTF-8 locale when the caller's is another (LANG=C).
# Fluxpinel reads as UTF-8 in any locale.
unless Encoding.find("locale") == Encoding::UTF_8
  ENV["LC_ALL"] = "C.UTF-8"
  Encoding.default_external = Encoding::UTF_8
end
