class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  has_many :friends, dependent: :destroy
  has_many :phones, as: :phoneable, dependent: :destroy
  accepts_nested_attributes_for :phones, allow_destroy: true

  # Companions where this user is the owner
  has_many :companions, dependent: :destroy
  has_many :companioned_friends, through: :companions, source: :colleague

  # Companions where this user is the colleague (reverse relationship)
  has_many :reverse_companions, class_name: "Companion", foreign_key: "colleague_id", dependent: :destroy
  has_many :users_who_companioned_me, through: :reverse_companions, source: :user

  # Enum for gender must come last
  enum :gender, { male: 0, female: 1, other: 2 }

end
