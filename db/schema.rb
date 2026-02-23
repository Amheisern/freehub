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

ActiveRecord::Schema[7.1].define(version: 2026_01_26_215346) do
  create_table "notes", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.text "text"
    t.string "notable_type"
    t.integer "notable_id"
    t.integer "created_by_id"
    t.integer "updated_by_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.index ["created_by_id"], name: "fk_notes_created_by"
    t.index ["notable_type", "notable_id"], name: "index_notes_on_notable_type_and_notable_id"
    t.index ["updated_by_id"], name: "fk_notes_updated_by"
  end

  create_table "organizations", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name"
    t.string "key"
    t.string "timezone"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.string "location"
    t.index ["key"], name: "index_organizations_on_key", unique: true
  end

  create_table "people", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "full_name"
    t.string "street1"
    t.string "street2"
    t.string "city"
    t.string "state"
    t.string "postal_code"
    t.string "country"
    t.string "email"
    t.boolean "email_opt_out", default: false
    t.string "phone"
    t.boolean "staff", default: false
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.integer "created_by_id"
    t.integer "updated_by_id"
    t.integer "organization_id"
    t.integer "yob"
    t.index ["created_by_id"], name: "fk_people_created_by"
    t.index ["organization_id"], name: "fk_people_organization"
    t.index ["updated_by_id"], name: "fk_people_updated_by"
  end

  create_table "roles", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", limit: 40
    t.string "authorizable_type", limit: 40
    t.integer "authorizable_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
  end

  create_table "roles_users", id: false, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.integer "user_id"
    t.integer "role_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
  end

  create_table "services", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.date "start_date"
    t.date "end_date"
    t.boolean "paid", default: false
    t.boolean "volunteered", default: false
    t.string "service_type_id"
    t.integer "person_id"
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.integer "created_by_id"
    t.integer "updated_by_id"
    t.index ["created_by_id"], name: "fk_services_created_by"
    t.index ["person_id"], name: "fk_services_person"
    t.index ["updated_by_id"], name: "fk_services_updated_by"
  end

  create_table "taggings", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.integer "tag_id"
    t.integer "taggable_id"
    t.integer "tagger_id"
    t.string "tagger_type"
    t.string "taggable_type"
    t.string "context"
    t.datetime "created_at", precision: nil
    t.index ["tag_id"], name: "index_taggings_on_tag_id"
    t.index ["taggable_id", "taggable_type", "context"], name: "index_taggings_on_taggable_id_and_taggable_type_and_context"
  end

  create_table "tags", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name"
  end

  create_table "users", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "login"
    t.string "email"
    t.string "name"
    t.string "crypted_password", limit: 40
    t.string "salt", limit: 40
    t.string "remember_token"
    t.datetime "remember_token_expires_at", precision: nil
    t.string "activation_code", limit: 40
    t.datetime "activated_at", precision: nil
    t.string "reset_code", limit: 40
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
  end

  create_table "visits", id: :integer, charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.datetime "arrived_at", precision: nil
    t.boolean "volunteer", default: false
    t.datetime "created_at", precision: nil
    t.datetime "updated_at", precision: nil
    t.integer "created_by_id"
    t.integer "updated_by_id"
    t.integer "person_id"
    t.boolean "staff"
    t.boolean "member"
    t.index ["created_by_id"], name: "fk_visits_created_by"
    t.index ["person_id", "arrived_at"], name: "index_visits_on_person_id_and_arrived_at"
    t.index ["updated_by_id"], name: "fk_visits_updated_by"
  end

  add_foreign_key "notes", "users", column: "created_by_id", name: "fk_notes_created_by"
  add_foreign_key "notes", "users", column: "updated_by_id", name: "fk_notes_updated_by"
  add_foreign_key "people", "organizations", name: "fk_people_organization"
  add_foreign_key "people", "users", column: "created_by_id", name: "fk_people_created_by"
  add_foreign_key "people", "users", column: "updated_by_id", name: "fk_people_updated_by"
  add_foreign_key "services", "people", name: "fk_services_person"
  add_foreign_key "services", "users", column: "created_by_id", name: "fk_services_created_by"
  add_foreign_key "services", "users", column: "updated_by_id", name: "fk_services_updated_by"
  add_foreign_key "visits", "people", name: "fk_visits_person"
  add_foreign_key "visits", "users", column: "created_by_id", name: "fk_visits_created_by"
  add_foreign_key "visits", "users", column: "updated_by_id", name: "fk_visits_updated_by"
end
