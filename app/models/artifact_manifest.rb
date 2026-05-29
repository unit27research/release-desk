class ArtifactManifest < ApplicationRecord
  belongs_to :release_candidate

  validates :name, :manifest_path, :hash_summary, :limitations, presence: true
  validates :artifact_count, numericality: { greater_than_or_equal_to: 0 }
end
