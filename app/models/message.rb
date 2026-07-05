class Message < ApplicationRecord
  belongs_to :pet

  ROLES = %w[user assistant].freeze

  validates :role, presence: true, inclusion: { in: ROLES }
  validates :content, presence: true
end
