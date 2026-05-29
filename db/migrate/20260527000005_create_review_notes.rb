class CreateReviewNotes < ActiveRecord::Migration[8.1]
  def change
    create_table :review_notes do |t|
      t.references :release_candidate, null: false, foreign_key: true
      t.string :category, null: false, default: "boundary"
      t.text :body, null: false

      t.timestamps
    end
  end
end
