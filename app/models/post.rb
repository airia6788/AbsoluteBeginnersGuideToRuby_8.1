class Post < ApplicationRecord
  # validations. Title length, or it has to exist.
  validates :title, presence: true
  validates :body, presence: true, length: { minimum: 10 }
end
