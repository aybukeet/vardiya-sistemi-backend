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

ActiveRecord::Schema[8.1].define(version: 2025_11_07_160402) do
  create_table "assignments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "date"
    t.integer "employee_id", null: false
    t.integer "shift_id", null: false
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_assignments_on_employee_id"
    t.index ["shift_id"], name: "index_assignments_on_shift_id"
  end

  create_table "employees", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.string "role"
    t.datetime "updated_at", null: false
  end

  create_table "shifts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "day"
    t.integer "employee_id"
    t.datetime "end_time"
    t.string "shift_type"
    t.datetime "start_time"
    t.datetime "updated_at", null: false
    t.index ["employee_id"], name: "index_shifts_on_employee_id"
  end

  add_foreign_key "assignments", "employees"
  add_foreign_key "assignments", "shifts"
  add_foreign_key "shifts", "employees"
end
