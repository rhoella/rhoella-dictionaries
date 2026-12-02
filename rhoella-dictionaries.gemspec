# frozen_string_literal: true

require_relative "lib/rhoella/dictionaries/version"

Gem::Specification.new do |spec|
  spec.name = "rhoella-dictionaries"
  spec.version = Rhoella::Dictionaries::VERSION
  spec.authors = ["Metanorma"]
  spec.email = ["open.source@ribose.com"]
  spec.summary = "The sealed dictionaries data package for the rhoella fleet"
  spec.description = "rhoella-dictionaries — the audited number-profile vocabulary " \
    "(docs/number-profiles/SPEC.md) as checksum-sealed YAML: the neutral structure root, " \
    "the language profiles, and the authority profiles (ISO/IEC Directives Part 2, SI " \
    "Brochure, ITU, ISO 2533, plain). Pure data — no code beyond the package PATH constant, " \
    "no dependencies. Install it alongside rhoella and the number-profile interpreter " \
    "resolves its data automatically; without it the interpreter raises the named " \
    "install-hint error."
  spec.homepage = "https://www.rhoella.org"
  spec.license = "BSD-2-Clause"

  spec.required_ruby_version = ">= 3.0"
  spec.files = Dir["lib/**/*.rb", "data/**/*.yml", "data/manifest.json", "README.md"]
  spec.require_paths = ["lib"]
end
