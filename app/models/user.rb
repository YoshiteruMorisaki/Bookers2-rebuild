class User < ApplicationRecord
  has_one_attached :profile_image
  has_many :books, dependent: :destroy
  has_secure_password
  has_many :sessions, dependent: :destroy

  validates :name, uniqueness: true, length: { in: 2..20 }
  validates :email_address, presence: true
  validates :password, length: { minimum: 6 }, if: -> { password.present? }
  validates :introduction, length: { maximum: 50 }, allow_blank: true

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
