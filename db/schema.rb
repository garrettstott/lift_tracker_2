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

ActiveRecord::Schema[8.1].define(version: 2026_05_10_211304) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "lift_sets", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "lift_id", null: false
    t.integer "reps"
    t.datetime "updated_at", null: false
    t.integer "weight"
    t.index ["lift_id"], name: "index_lift_sets_on_lift_id"
  end

  create_table "lift_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lifts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "lift_type_id", null: false
    t.datetime "updated_at", null: false
    t.bigint "workout_id", null: false
    t.index ["lift_type_id"], name: "index_lifts_on_lift_type_id"
    t.index ["workout_id"], name: "index_lifts_on_workout_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "workout_types", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.datetime "updated_at", null: false
  end

  create_table "workouts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "workout_type_id", null: false
    t.index ["workout_type_id"], name: "index_workouts_on_workout_type_id"
  end

  add_foreign_key "lift_sets", "lifts"
  add_foreign_key "lifts", "lift_types"
  add_foreign_key "lifts", "workouts"
  add_foreign_key "workouts", "workout_types"
end
