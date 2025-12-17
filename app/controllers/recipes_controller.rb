class RecipesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_recipe, only: [:show, :edit, :update, :destroy]
  def index
    @recipes = Recipe.all
  end

  def show
  end

  def new
    @recipe = current_user.recipes.build
    @recipe.recipe_ingredients.build #Build one empty ingredient row so the form shows at least one field
  end
  def create
    @recipe = current_user.recipes.build(recipe_params)
    if @recipe.save
      redirect_to @recipe, notice: "Recipe created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end
  def edit
  end
  def update
    if @recipe.update(recipe_params)
      redirect_to @recipe, notice: "Recipe updates successfully"
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def destroy
    @recipe.destroy
    redirect_to recipes_path, notice: "Recipe deleted!"
  end

  private

  def set_recipe
    @recipe = current_user.recipes.find(params[:id])
  end

  def recipe_params
    params.require(:recipe).permit(:title, :instructions, :prep_time, :servings,
    recipe_ingredients_attributes: [:id, :ingredient_id, :ingredient_name, :quantity, :unit, :_destroy]
    )
    #for deleting nested records->use _destroy
  end
end
