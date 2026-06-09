class Chapter < ApplicationRecord
  has_many :comments, dependent: :destroy
end
