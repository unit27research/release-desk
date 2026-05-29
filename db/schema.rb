# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_05_27_000005) do
  create_table "artifact_manifests", force: :cascade do |t|
    t.integer "artifact_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.string "hash_summary", null: false
    t.text "limitations", null: false
    t.string "manifest_path", null: false
    t.string "name", null: false
    t.integer "release_candidate_id", null: false
    t.datetime "updated_at", null: false
    t.index ["release_candidate_id"], name: "index_artifact_manifests_on_release_candidate_id"
  end

  create_table "checklist_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "label", null: false
    t.integer "position", default: 0, null: false
    t.integer "release_candidate_id", null: false
    t.boolean "required", default: true, null: false
    t.string "status", default: "open", null: false
    t.datetime "updated_at", null: false
    t.index ["release_candidate_id"], name: "index_checklist_items_on_release_candidate_id"
  end

  create_table "claims", force: :cascade do |t|
    t.string "boundary_status", default: "unchecked", null: false
    t.datetime "created_at", null: false
    t.integer "release_candidate_id", null: false
    t.string "risk_level", default: "medium", null: false
    t.string "supported_scope", null: false
    t.text "text", null: false
    t.datetime "updated_at", null: false
    t.index ["release_candidate_id"], name: "index_claims_on_release_candidate_id"
  end

  create_table "release_candidates", force: :cascade do |t|
    t.text "boundary_note", null: false
    t.datetime "created_at", null: false
    t.string "release_scope", null: false
    t.string "status", default: "reviewing", null: false
    t.text "summary", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
  end

  create_table "review_notes", force: :cascade do |t|
    t.text "body", null: false
    t.string "category", default: "boundary", null: false
    t.datetime "created_at", null: false
    t.integer "release_candidate_id", null: false
    t.datetime "updated_at", null: false
    t.index ["release_candidate_id"], name: "index_review_notes_on_release_candidate_id"
  end

  add_foreign_key "artifact_manifests", "release_candidates"
  add_foreign_key "checklist_items", "release_candidates"
  add_foreign_key "claims", "release_candidates"
  add_foreign_key "review_notes", "release_candidates"
end
