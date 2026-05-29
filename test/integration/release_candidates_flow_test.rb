require "test_helper"

class ReleaseCandidatesFlowTest < ActionDispatch::IntegrationTest
  test "home page renders release desk with seeded release boundaries" do
    candidate = ReleaseCandidate.create!(
      title: "Example repo release review",
      summary: "Synthetic public repo release checked before it leaves the desk.",
      release_scope: "public GitHub README and demo artifacts",
      status: "reviewing",
      boundary_note: "Artifact manifest records artifacts; it does not prove the claim."
    )
    candidate.claims.create!(
      text: "Artifact Manifest packages local artifacts with hashes and boundaries.",
      supported_scope: "local synthetic demo artifacts",
      boundary_status: "bounded",
      risk_level: "medium"
    )
    candidate.artifact_manifests.create!(
      name: "Synthetic artifact manifest",
      manifest_path: "examples/generated/evidence_packet.json",
      artifact_count: 2,
      hash_summary: "2 SHA-256 hashes recorded",
      limitations: "Synthetic demo only."
    )
    candidate.checklist_items.create!(label: "Tests pass", status: "done", required: true, position: 1)
    candidate.checklist_items.create!(label: "Release approval recorded", status: "open", required: true, position: 2)
    candidate.review_notes.create!(
      category: "boundary",
      body: "Release cannot leave the desk until approval is recorded."
    )

    get root_path

    assert_response :success
    assert_select "h1", "Release Desk"
    assert_select ".status-panel button", 0
    assert_select ".status-label", text: "Release State"
    assert_select ".status-value", text: "Needs human review"
    assert_includes response.body, "Example repo release review"
    assert_includes response.body, "A local review surface for checking whether a public release has claims, artifacts, boundary notes, and approval gates in one place."
    assert_includes response.body, "Open demo review"
    assert_includes response.body, "Start here"
    assert_includes response.body, "Create or open a release review"
    assert_includes response.body, "Add the inputs"
    assert_includes response.body, "Review Queue"
    assert_includes response.body, "Artifact manifest records artifacts; it does not prove the claim."
    assert_includes response.body, "1 claims / 1 open required gates"
    assert_includes response.body, "Release approval recorded"
    assert_includes response.body, "Release cannot leave the desk until approval is recorded."
  end

  test "local user can create and maintain a release review" do
    post release_candidates_path, params: {
      release_candidate: {
        title: "Synthetic tool release",
        summary: "A local candidate for public review.",
        release_scope: "README, tests, and local demo output",
        status: "reviewing",
        boundary_note: "Local artifacts do not establish broad adoption."
      }
    }

    candidate = ReleaseCandidate.find_by!(title: "Synthetic tool release")
    assert_redirected_to release_candidate_path(candidate)

    post release_candidate_claims_path(candidate), params: {
      claim: {
        text: "The tool is ready for public inspection.",
        supported_scope: "local repo review only",
        boundary_status: "bounded",
        risk_level: "medium"
      }
    }
    post release_candidate_artifact_manifests_path(candidate), params: {
      artifact_manifest: {
        name: "Local demo output",
        manifest_path: "examples/output.md",
        artifact_count: 1,
        hash_summary: "one local artifact recorded",
        limitations: "Synthetic local demo only."
      }
    }
    post release_candidate_checklist_items_path(candidate), params: {
      checklist_item: {
        label: "Release approval recorded",
        status: "open",
        required: "1"
      }
    }
    post release_candidate_review_notes_path(candidate), params: {
      review_note: {
        category: "boundary",
        body: "Do not describe this as externally validated."
      }
    }

    claim = candidate.claims.find_by!(text: "The tool is ready for public inspection.")
    patch release_candidate_claim_path(candidate, claim), params: {
      claim: {
        text: "The tool is ready for local public inspection.",
        supported_scope: "local repo review only",
        boundary_status: "bounded",
        risk_level: "low"
      }
    }

    gate = candidate.checklist_items.find_by!(label: "Release approval recorded")
    patch release_candidate_checklist_item_path(candidate, gate), params: {
      checklist_item: { status: "done" }
    }

    manifest = candidate.artifact_manifests.find_by!(name: "Local demo output")
    delete release_candidate_artifact_manifest_path(candidate, manifest)

    get release_candidate_path(candidate)

    assert_response :success
    assert_includes response.body, "Input Map"
    assert_includes response.body, "Put the public wording under claims"
    assert_includes response.body, "Put screenshots, files, hashes, or demo outputs under supporting artifacts"
    assert_includes response.body, "Put caveats, limits, and unresolved concerns under boundary notes"
    assert_includes response.body, "Claim text"
    assert_includes response.body, "Supported scope"
    assert_includes response.body, "New claim text"
    assert_includes response.body, "Gate label"
    assert_includes response.body, "New gate label"
    assert_includes response.body, "Note body"
    assert_includes response.body, "Synthetic tool release"
    assert_includes response.body, "The tool is ready for local public inspection."
    assert_includes response.body, "Do not describe this as externally validated."
    assert_includes response.body, "1 claims / 0 open required gates"
    assert_includes response.body, "Release gates closed"
    assert_not_includes response.body, "Local demo output"
  end

  test "invalid nested review records return to the desk without creating records" do
    candidate = ReleaseCandidate.create!(
      title: "Synthetic release candidate",
      summary: "A local demo release with bounded claims.",
      release_scope: "synthetic public demo",
      status: "reviewing",
      boundary_note: "Not a verifier or certification system."
    )

    assert_no_difference -> { candidate.claims.count } do
      post release_candidate_claims_path(candidate), params: {
        claim: {
          text: "",
          supported_scope: "",
          boundary_status: "bounded",
          risk_level: "medium"
        }
      }
    end

    assert_redirected_to release_candidate_path(candidate)
    follow_redirect!

    assert_response :success
    assert_includes response.body, "Claim could not be saved"
  end

  test "seed data keeps one synthetic demo review" do
    2.times { Rails.application.load_seed }

    assert_equal 1, ReleaseCandidate.where(title: "Example repo release review").count

    get root_path

    assert_response :success
    assert_select "article.candidate-card", 1
    assert_includes response.body, "Open demo review"
  end
end
