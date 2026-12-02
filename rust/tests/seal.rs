//! The seal: every embedded artifact verifies against the manifest
//! (sha256 + membership), and the count matches the bake.

#[test]
fn every_embedded_artifact_verifies() {
    let count = rhoella_dictionaries::verify().expect("the seal verifies");
    assert_eq!(count, 9, "artifact count drifted");
}
