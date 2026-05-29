require "test_helper"

class ReleaseCandidateTest < ActiveSupport::TestCase
  test "ready_for_release requires all required checklist items to be done" do
    candidate = ReleaseCandidate.create!(
      title: "Synthetic release candidate",
      summary: "A local demo release with bounded claims.",
      release_scope: "synthetic public demo",
      status: "reviewing",
      boundary_note: "Not a verifier or certification system."
    )

    candidate.checklist_items.create!(label: "Tests pass", status: "done", required: true, position: 1)
    candidate.checklist_items.create!(label: "Boundary copy checked", status: "open", required: true, position: 2)
    candidate.checklist_items.create!(label: "Optional screenshot refreshed", status: "open", required: false, position: 3)

    assert_not candidate.ready_for_release?

    candidate.checklist_items.find_by!(label: "Boundary copy checked").update!(status: "done")

    assert candidate.ready_for_release?
  end

  test "ready_for_release is false when no required gates exist" do
    candidate = ReleaseCandidate.create!(
      title: "Synthetic release candidate",
      summary: "A local demo release with bounded claims.",
      release_scope: "synthetic public demo",
      status: "reviewing",
      boundary_note: "Not a verifier or certification system."
    )

    assert_not candidate.ready_for_release?
    assert_equal "Needs human review", candidate.release_state_label
  end

  test "risk_summary reports claim and checklist counts" do
    candidate = ReleaseCandidate.create!(
      title: "Synthetic release candidate",
      summary: "A local demo release with bounded claims.",
      release_scope: "synthetic public demo",
      status: "reviewing",
      boundary_note: "Not a verifier or certification system."
    )
    candidate.claims.create!(
      text: "Release Desk prevents bad public claims.",
      supported_scope: "local seeded demo only",
      boundary_status: "overextended",
      risk_level: "high"
    )
    candidate.checklist_items.create!(label: "Tests pass", status: "done", required: true, position: 1)
    candidate.checklist_items.create!(label: "README boundary checked", status: "open", required: true, position: 2)

    assert_equal "1 claims / 1 open required gates", candidate.risk_summary
  end
end
