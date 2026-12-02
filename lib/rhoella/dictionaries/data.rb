# frozen_string_literal: true

module Rhoella
  module Dictionaries
    # The profiles directory the number-profile interpreter resolves as
    # its gem data (Rhoella::Profiles gem_data_path requires
    # "rhoella/dictionaries" and joins base.yml / languages /
    # authorities under this path).
    PATH = File.expand_path("../../../data/profiles", __dir__).freeze
  end
end
