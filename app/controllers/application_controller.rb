class ApplicationController < ActionController::Base
  include Pundit::Authorization

  allow_browser versions: :modern

  stale_when_importmap_changes

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private

  def user_not_authorized
    flash[:alert] = "You are not authorized to perform this action."
    if request.referer.present? && request.referer != request.url
      redirect_to(request.referer)
    else
      redirect_to(root_path)
    end
  end
end
