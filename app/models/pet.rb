class Pet < ApplicationRecord
  belongs_to :user
  has_many :vaccinations, dependent: :destroy
  has_many :documents, dependent: :destroy
  has_many :messages, dependent: :destroy

  # Dropdown suggestions only — species stays free text, so any value is valid
  SPECIES_OPTIONS = %w[dog cat bird rabbit reptile fish].freeze

  validates :name, presence: true
  validates :species, presence: true
  validates :sex, inclusion: { in: %w[male female unknown] }
  validates :birthday, comparison: { less_than_or_equal_to: -> { Date.current } }, allow_nil: true
  validates :weight, numericality: { greater_than: 0 }, allow_nil: true
end
