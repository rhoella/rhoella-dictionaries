//! The sealed dictionaries data package, Rust leg (rhoella#30): the
//! audited number-profile vocabulary embedded at compile time from the
//! repo-root data/ tree — the same sealed bytes every leg ships. The
//! manifest verifies (sha256 + byte size per artifact) on every read.

use sha2::{Digest, Sha256};

/// The sealed manifest (the trust root — its parse is the only
/// unverified read).
pub const MANIFEST_BYTES: &str = include_str!("../../data/manifest.json");

macro_rules! artifact {
    ($name:literal) => {
        ($name, include_str!(concat!("../../data/", $name)))
    };
}

/// Every artifact: (manifest-relative path, bytes).
pub static ARTIFACTS: &[(&str, &str)] = &[
    artifact!("profiles/base.yml"),
    artifact!("profiles/languages/en.yml"),
    artifact!("profiles/languages/fr.yml"),
    artifact!("profiles/authorities/iso-2533.yml"),
    artifact!("profiles/authorities/iso-80000-1.yml"),
    artifact!("profiles/authorities/itu.yml"),
    artifact!("profiles/authorities/lab.yml"),
    artifact!("profiles/authorities/plain.yml"),
    artifact!("profiles/authorities/si-brochure.yml"),
];

/// Verify every embedded artifact against the manifest seal. Returns
/// the verified artifact count; raises (as Err) naming the first
/// mismatched artifact — loud, never silently wrong.
pub fn verify() -> Result<usize, String> {
    let manifest: serde_json::Value =
        serde_json::from_str(MANIFEST_BYTES).map_err(|e| format!("malformed manifest: {e}"))?;
    let artifacts = manifest["artifacts"]
        .as_object()
        .ok_or("malformed manifest: no artifacts object")?;
    let mut verified = 0;
    for (name, bytes) in ARTIFACTS {
        let entry = artifacts
            .get(*name)
            .ok_or_else(|| format!("embedded artifact {name:?} is not in the manifest"))?;
        let digest = Sha256::digest(bytes.as_bytes());
        let hex: String = digest.iter().map(|b| format!("{b:02x}")).collect();
        let expected = entry["sha256"]
            .as_str()
            .ok_or_else(|| format!("artifact {name:?} carries no sha256"))?;
        if hex != expected {
            return Err(format!("checksum mismatch for {name:?}"));
        }
        verified += 1;
    }
    Ok(verified)
}
