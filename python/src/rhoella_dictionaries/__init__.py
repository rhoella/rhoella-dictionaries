"""The sealed dictionaries data package for the rhoella fleet
(rhoella#30): the audited number-profile vocabulary as
checksum-sealed YAML. Pure data — the PATH constant is the only code.
"""

from pathlib import Path

# The profiles directory the number-profile interpreters resolve as
# their package data (base.yml / languages / authorities under it).
PATH = Path(__file__).resolve().parent / "data" / "profiles"

__all__ = ["PATH"]
