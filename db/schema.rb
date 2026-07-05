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

ActiveRecord::Schema[8.1].define(version: 2026_07_05_151204) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "documents", force: :cascade do |t|
    t.string "category"
    t.datetime "created_at", null: false
    t.bigint "pet_id", null: false
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["pet_id"], name: "index_documents_on_pet_id"
  end

  create_table "messages", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.bigint "pet_id", null: false
    t.string "role"
    t.datetime "updated_at", null: false
    t.index ["pet_id"], name: "index_messages_on_pet_id"
  end

  create_table "pets", force: :cascade do |t|
    t.date "birthday"
    t.string "breed"
    t.datetime "created_at", null: false
    t.string "name"
    t.string "sex", default: "unknown", null: false
    t.string "species"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.decimal "weight"
    t.index ["user_id"], name: "index_pets_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.string "username"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "vaccinations", force: :cascade do |t|
    t.date "administered_on"
    t.string "brand"
    t.datetime "created_at", null: false
    t.string "diseases"
    t.bigint "pet_id", null: false
    t.datetime "updated_at", null: false
    t.index ["pet_id"], name: "index_vaccinations_on_pet_id"
  end

  add_foreign_key "documents", "pets"
  add_foreign_key "messages", "pets"
  add_foreign_key "pets", "users"
  add_foreign_key "vaccinations", "pets"
end
