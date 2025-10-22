class Api::V1::Blog < ApplicationRecord
  has_many :posts, dependent: :destroy  # <-- BU SATIRI EKLE
end
