class ProfilesController < ApplicationController
  before_action :set_profile, only: [:show, :edit, :update]
  # def new
  #   @profile = Profile.new
  # end
  # def create 
  #   @profile = Profile.new(profile_params)
  #   if @profile.save
  #     redirect_to profile_path(@profile), notice: "profile created successfully"
  #   else
  #     render :new, status: :unprocessable_entity
  #   end
  # end
  def show
    
  end

  def edit
  end

  def update
    if @profile.update(profile_params)
      redirect_to profile_path,notice: "Profile updated successfully!"
    else
      render :edit, status: :unprocessable_entity
    end
  end
  private

  def set_profile
    @profile = Profile.find(params[:id])
  end

  def profile_params
    params.require(:profile).permit(:username, :bio)
  end
end
