class CreateClaims < ActiveRecord::Migration[8.1]
  def change
    create_table :claims do |t|
      t.references :release_candidate, null: false, foreign_key: true
      t.text :text, null: false
      t.string :supported_scope, null: false
      t.string :boundary_status, null: false, default: "unchecked"
      t.string :risk_level, null: false, default: "medium"

      t.timestamps
    end
  end
end
