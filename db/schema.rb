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

ActiveRecord::Schema[8.1].define(version: 2026_07_05_120927) do
  create_table "billable_hours", force: :cascade do |t|
    t.integer "client_id", null: false
    t.integer "consultant_id", null: false
    t.datetime "created_at", null: false
    t.datetime "ends"
    t.datetime "start"
    t.datetime "updated_at", null: false
    t.index ["client_id"], name: "index_billable_hours_on_client_id"
    t.index ["consultant_id"], name: "index_billable_hours_on_consultant_id"
  end

  create_table "clients", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "consultants", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "billable_hours", "clients"
  add_foreign_key "billable_hours", "consultants"
end
