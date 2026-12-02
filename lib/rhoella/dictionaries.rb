# frozen_string_literal: true

require_relative "dictionaries/version"

module Rhoella
  # The sealed dictionaries data package (rhoella#30): the audited
  # number-profile vocabulary (docs/number-profiles/SPEC.md) as
  # checksum-sealed YAML — the neutral structure root, the language
  # profiles, and the authority profiles (ISO/IEC Directives Part 2,
  # SI Brochure, ITU, ISO 2533, plain). Pure data — no code beyond the
  # package PATH constant, no dependencies. Install it alongside
  # rhoella and the number-profile interpreter resolves its data
  # automatically; without it the interpreter raises the named
  # install-hint error.
  module Dictionaries
  end
end

require_relative "dictionaries/data"
