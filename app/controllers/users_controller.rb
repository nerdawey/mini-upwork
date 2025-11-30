class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user

  def show
    authorize @user
    result = Users::ProfileService.new(@user).call
    @profile_data = result.data
  end

  def edit
    authorize @user
  end

  def update
    authorize @user
    if params[:user][:remove_photo] == "true"
      @user.photo.purge
      redirect_to profile_path, notice: "Profile photo removed successfully!"
    elsif @user.update(user_params)
      redirect_to profile_path, notice: "Profile updated successfully!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = current_user
  end

  def user_params
    params.require(:user).permit(:name, :phone, :country, :photo)
  end
end
