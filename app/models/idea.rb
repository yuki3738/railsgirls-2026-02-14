class Idea < ApplicationRecord
  has_one_attached :picture
  has_many :comments, dependent: :destroy

  validates :name, presence: true
end
