class Api::V1::Post < ApplicationRecord
  belongs_to :blog
  has_many :comments, dependent: :destroy
end
