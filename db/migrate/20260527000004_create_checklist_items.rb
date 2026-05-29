class CreateChecklistItems < ActiveRecord::Migration[8.1]
  def change
    create_table :checklist_items do |t|
      t.references :release_candidate, null: false, foreign_key: true
      t.string :label, null: false
      t.string :status, null: false, default: "open"
      t.boolean :required, null: false, default: true
      t.integer :position, null: false, default: 0

      t.timestamps
    end
  end
end
