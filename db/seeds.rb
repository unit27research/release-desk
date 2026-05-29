demo_title = "Example repo release review"

ReleaseCandidate.where.not(title: demo_title).destroy_all

demo_candidates = ReleaseCandidate.where(title: demo_title).order(:id)
candidate = demo_candidates.first || ReleaseCandidate.new(title: demo_title)
demo_candidates.offset(1).destroy_all

candidate.update!(
  summary: "Synthetic public repo release checked before it leaves the desk.",
  release_scope: "public GitHub README, MIT license, CI checks, and generated demo artifacts",
  status: "reviewing",
  boundary_note: "Artifact manifest records artifacts and hashes; it does not prove the public claim."
)

candidate.claims.destroy_all
candidate.claims.create!(
  text: "Artifact Manifest packages local artifacts with hashes and evidence boundaries.",
  supported_scope: "local synthetic demo artifacts and repo documentation",
  boundary_status: "bounded",
  risk_level: "medium"
)

candidate.artifact_manifests.destroy_all
candidate.artifact_manifests.create!(
  name: "Synthetic Artifact Manifest packet",
  manifest_path: "examples/generated/evidence_packet.json",
  artifact_count: 2,
  hash_summary: "2 SHA-256 hashes recorded in the local demo output",
  limitations: "Synthetic demo only; hashes prove file identity, not truth or release safety."
)

candidate.checklist_items.destroy_all
[
  [ "README boundary language checked", "done", true ],
  [ "MIT license present", "done", true ],
  [ "CI workflow present", "done", true ],
  [ "Tests pass locally", "done", true ],
  [ "Release approval recorded", "open", true ],
  [ "Optional screenshot refreshed", "open", false ]
].each_with_index do |(label, status, required), index|
  candidate.checklist_items.create!(
    label: label,
    status: status,
    required: required,
    position: index + 1
  )
end

candidate.review_notes.destroy_all
candidate.review_notes.create!(
  category: "boundary",
  body: "This local desk can organize release evidence, but it cannot determine whether a claim is true."
)
