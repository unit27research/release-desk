class CreateReleaseCandidates < ActiveRecord::Migration[8.1]
  def change
    create_table :release_candidates do |t|
      t.string :title, null: false
      t.text :summary, null: false
      t.string :release_scope, null: false
      t.string :status, null: false, default: "reviewing"
      t.text :boundary_note, null: false

      t.timestamps
    end
  end
end
