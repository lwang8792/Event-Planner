class Event < ApplicationRecord
  belongs_to :user
  belongs_to :category

  has_many :registrations, dependent: :destroy
  has_many :users, through: :registrations
  has_many :comments, dependent: :destroy

  validates :title, presence: true
  validates :description, presence: true
  validates :location, presence: true
  validates :event_date, presence: true
  validates :capacity, numericality: { greater_than_or_equal_to: 0 }
end