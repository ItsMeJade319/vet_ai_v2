class Document < ApplicationRecord
  belongs_to :pet

  CATEGORIES = %w[medical_record certificate].freeze

  validates :title, presence: true
  validates :category, presence: true, inclusion: { in: CATEGORIES }
end
