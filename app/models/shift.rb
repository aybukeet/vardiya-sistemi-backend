class Shift < ApplicationRecord
  belongs_to :employee, optional: true
end
