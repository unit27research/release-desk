class ReviewNote < ApplicationRecord
  belongs_to :release_candidate

  validates :category, :body, presence: true
end
