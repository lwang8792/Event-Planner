class User < ApplicationRecord
  has_secure_password

  has_many :events, dependent: :destroy
  has_many :registrations, dependent: :destroy
  has_many :comments, dependent: :destroy

  has_many :registered_events,
           through: :registrations,
           source: :event
           
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end