# rhoella-dictionaries

> **DEPRECATED.** Number formatting is [plurimath](https://github.com/plurimath/plurimath)'s
> algorithm and the publication conventions this package carried (ISO 80000-1, ITU, SI
> Brochure, ISO 2533 formats) are plurimath data now; rhoella keeps only the CLDR number
> config (`Rhoella.number_format`, in the rhoella-cldr data). No consumer remains — the
> rhoella number-profile renderer that read this package is deprecated as well. The package
> stays published for existing locks and receives no further data.

The sealed dictionaries data package for the [rhoella](https://www.rhoella.org)
fleet — the audited number-profile vocabulary
([SPEC](https://github.com/rhoella/rhoella/blob/main/docs/number-profiles/SPEC.md))
as checksum-sealed YAML:

- `profiles/base.yml` — the neutral structure root (rounding, precision,
  notation, exponent, signs, radix); structure keys are TOTAL here.
- `profiles/languages/` — the symbol-key language profiles (decimal,
  grouping); disjoint from the structure keys, so composition cannot
  cancel accidentally.
- `profiles/authorities/` — the authority profiles: ISO/IEC Directives
  Part 2 (comma in every language version), SI Brochure, ITU, ISO 2533,
  plain (grouping off), lab.

Pure data. No code beyond the package `PATH` constant, no dependencies.
Install it alongside [rhoella](https://github.com/rhoella/rhoella) and
the number-profile interpreter resolves its data automatically:

```console
$ gem install rhoella rhoella-dictionaries
$ ruby -rrhoella -e 'puts Rhoella.render_number("9.80616", profile: "si-brochure", lang: "fr")'
```

Without the package, the interpreter raises the named install-hint
error; hosts may also point `Rhoella::Profiles.data_path =` or
`ENV["RHOELLA_PROFILES_DATA"]` at an explicit profiles directory.

## The seal

`data/manifest.json` carries a sha256 + byte size per artifact. CI
verifies the seal and never re-bakes; hosts may verify with
`ruby tools/verify.rb`.
