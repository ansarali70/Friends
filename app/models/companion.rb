class Companion < ApplicationRecord
  belongs_to :user

  belongs_to :colleague, class_name: "User"

  validates :user_id, presence: true
end
