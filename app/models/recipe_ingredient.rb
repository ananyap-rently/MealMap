class RecipeIngredient < ApplicationRecord
  belongs_to :recipe
  belongs_to :ingredient

  attr_accessor :ingredient_name

  before_validation :process_ingredient

  private

  def process_ingredient
    if ingredient_name.present?
      self.ingredient = Ingredient.find_or_create_by(name: ingredient_name.strip.downcase)
    end
  end
end
