class Applications::ListService < BaseService
  def initialize(user, job = nil)
    @user = user
    @job = job
  end

  def call
    applications = if @job && @user.client? && @job.user == @user
      @job.applications.order(created_at: :desc)
    elsif @user.freelancer?
      @user.applications.order(created_at: :desc)
    else
      Application.none
    end

    success(applications: applications)
  end
end
