#!/usr/bin/env ruby
# frozen_string_literal: true

# The seal verification (the CI gate): every manifest artifact's sha256
# and byte size matches the disk, and the disk matches the manifest
# exactly. No network, no re-bake.
#
#   ruby tools/verify.rb

require "digest"
require "json"

DATA = File.expand_path("data", Dir.pwd)
manifest = JSON.parse(File.read(File.join(DATA, "manifest.json")))

failures = []
manifest["artifacts"].each do |rel, entry|
  path = File.join(DATA, rel)
  unless File.exist?(path)
    failures << "#{rel.inspect} is in the manifest but missing on disk"
    next
  end
  digest = Digest::SHA256.file(path).hexdigest
  failures << "checksum mismatch for #{rel.inspect}" unless digest == entry["sha256"]
  size = File.size(path)
  failures << "byte size mismatch for #{rel.inspect}" unless size == entry["bytes"]
end

on_disk = Dir.glob("**/*.yml", base: DATA).sort
manifested = manifest["artifacts"].keys.sort
(on_disk - manifested).each do |rel|
  failures << "#{rel.inspect} exists on disk but is not in the manifest (unsealed artifact)"
end
(manifested - on_disk).each do |rel|
  failures << "#{rel.inspect} is in the manifest but missing on disk"
end

if failures.empty?
  puts "seal: #{manifest['artifacts'].size} artifacts verify against the manifest"
else
  puts "verify FAILED — #{failures.size} problem(s):"
  failures.each { |f| puts "  - #{f}" }
  exit 1
end
