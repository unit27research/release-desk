class Claim < ApplicationRecord
  belongs_to :release_candidate

  validates :text, :supported_scope, :boundary_status, :risk_level, presence: true
end
