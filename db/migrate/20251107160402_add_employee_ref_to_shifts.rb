class AddEmployeeRefToShifts < ActiveRecord::Migration[7.0]
  def change
    add_reference :shifts, :employee, foreign_key: true, null: true
  end
end
