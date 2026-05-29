class ReleaseCandidate < ApplicationRecord
  has_many :claims, dependent: :destroy
  has_many :artifact_manifests, dependent: :destroy
  has_many :checklist_items, -> { order(:position, :id) }, dependent: :destroy
  has_many :review_notes, dependent: :destroy

  validates :title, :summary, :release_scope, :status, :boundary_note, presence: true

  def ready_for_release?
    required_gates = checklist_items.required
    status != "blocked" && required_gates.any? && required_gates.all?(&:done?)
  end

  def release_state_label
    return "Blocked" if status == "blocked"
    return "Release gates closed" if ready_for_release?

    "Needs human review"
  end

  def risk_summary
    "#{claims.count} claims / #{checklist_items.required.open.count} open required gates"
  end
end
