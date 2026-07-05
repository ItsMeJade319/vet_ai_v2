class Vaccination < ApplicationRecord
  belongs_to :pet

  validates :brand, presence: true
  validates :administered_on, presence: true,
    comparison: { less_than_or_equal_to: -> { Date.current }, allow_nil: true }
end
