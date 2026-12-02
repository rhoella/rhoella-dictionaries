#!/usr/bin/env ruby
# frozen_string_literal: true

# The dictionaries seal (rhoella#30): every data/profiles/**/*.yml file
# gets a sha256 + byte-size entry in data/manifest.json. OFFLINE tooling
# like bake_cldr.rb — CI never re-bakes; it verifies the seal.
#
#   ruby tools/bake.rb

require "digest"
require "fileutils"
require "json"

DATA = File.expand_path("data", Dir.pwd)

entries = {}
Dir.glob("**/*.yml", base: DATA).sort.each do |rel|
  path = File.join(DATA, rel)
  entries[rel] = {
    "sha256" => Digest::SHA256.file(path).hexdigest,
    "bytes" => File.size(path),
  }
end
raise "no profile artifacts found" if entries.empty?

manifest = {
  "package" => "rhoella-dictionaries",
  "schema" => 1,
  "artifacts" => entries,
}
File.write(File.join(DATA, "manifest.json"), JSON.pretty_generate(manifest) << "\n")
puts "sealed #{entries.size} profile artifacts into data/manifest.json"
