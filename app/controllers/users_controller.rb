class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user

  def show
    authorize @user
    result = Users::ProfileService.new(@user).call
    @profile_data = result.data
  end

  private

  def set_user
    @user = current_user
  end
end
