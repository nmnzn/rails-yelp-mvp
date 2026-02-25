class Restaurant < ApplicationRecord
  has_many :reviews, dependent: :destroy
  SPECIES = ["chinese", "italian", "japanese", "french", "belgian"]
  validates_presence_of :name, :address
  validates_inclusion_of :category, { in: SPECIES }
end
