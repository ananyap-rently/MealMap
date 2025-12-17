class Recipe < ApplicationRecord
  belongs_to :user
  has_many :recipe_ingredients, dependent: :destroy
  has_many :ingredients, through: :recipe_ingredients
  #recipe can receive attributes for recipe_ingredients in the same form or request
  accepts_nested_attributes_for :recipe_ingredients, allow_destroy: true
end
