class CreateArtifactManifests < ActiveRecord::Migration[8.1]
  def change
    create_table :artifact_manifests do |t|
      t.references :release_candidate, null: false, foreign_key: true
      t.string :name, null: false
      t.string :manifest_path, null: false
      t.integer :artifact_count, null: false, default: 0
      t.string :hash_summary, null: false
      t.text :limitations, null: false

      t.timestamps
    end
  end
end
