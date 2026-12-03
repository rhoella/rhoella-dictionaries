# frozen_string_literal: true

require_relative "lib/rhoella/dictionaries/version"

Gem::Specification.new do |spec|
  spec.name = "rhoella-dictionaries"
  spec.version = Rhoella::Dictionaries::VERSION
  spec.authors = ["Metanorma"]
  spec.email = ["open.source@ribose.com"]
  spec.summary = "DEPRECATED — the sealed dictionaries data package for the rhoella fleet; the number profiles live in plurimath"
  spec.description = "DEPRECATED: the number-profile data this package carried is publication convention and lives in " \
    "plurimath now; rhoella keeps only the CLDR number config (rhoella-cldr). rhoella-dictionaries held the " \
    "audited number-profile vocabulary as checksum-sealed YAML: the neutral structure root, the language " \
    "profiles, and the authority profiles (ISO/IEC Directives Part 2, SI Brochure, ITU, ISO 2533, plain). " \
    "Pure data, no dependencies; no consumer remains."
  spec.homepage = "https://www.rhoella.org"
  spec.license = "BSD-2-Clause"

  spec.required_ruby_version = ">= 3.0"
  spec.files = Dir["lib/**/*.rb", "data/**/*.yml", "data/manifest.json", "README.md"]
  spec.require_paths = ["lib"]
end
