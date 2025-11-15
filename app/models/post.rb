class Post < ApplicationRecord
  validates :title, presence: true, uniqueness: true
  validates :content, presence: true, length: { minimum: 10 }
  belongs_to :user
end
