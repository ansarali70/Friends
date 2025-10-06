class Friend < ApplicationRecord
    belongs_to :user
    has_many :companions, dependent: :destroy
    has_many :users, through: :companions
    has_many :phones, as: :phoneable, dependent: :destroy

end

