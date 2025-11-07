class AddDayToShifts < ActiveRecord::Migration[8.1]
  def change
    add_column :shifts, :day, :string
  end
end
