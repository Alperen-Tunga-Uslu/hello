class Api::V1::Comment < ApplicationRecord
  belongs_to :post
end
