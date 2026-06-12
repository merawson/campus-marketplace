class User < ApplicationRecord
end
class User < ApplicationRecord
  has_secure_password

  has_many :items, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorite_items, through: :favorites, source: :item

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
