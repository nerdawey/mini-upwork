class Users::ProfileService < BaseService
  def initialize(user)
    @user = user
  end

  def call
    success(
      user: @user,
      jobs: @user.jobs.order(created_at: :desc),
      applications: @user.applications.order(created_at: :desc),
      stats: {
        jobs_posted: @user.jobs.count,
        jobs_open: @user.jobs.where(status: 'open').count,
        applications_submitted: @user.applications.count,
        applications_pending: @user.applications.where(status: 'pending').count,
        applications_accepted: @user.applications.where(status: 'accepted').count
      }
    )
  end
end
