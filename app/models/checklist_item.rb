class ChecklistItem < ApplicationRecord
  belongs_to :release_candidate

  scope :required, -> { where(required: true) }
  scope :open, -> { where.not(status: "done") }

  validates :label, :status, presence: true
  validates :position, numericality: { only_integer: true }

  def done?
    status == "done"
  end
end
