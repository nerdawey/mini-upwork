class Users::ProfileService < BaseService
  def initialize(user)
    @user = user
  end

  def call
    success(
      user: @user,
      jobs: @user.jobs.order(created_at: :desc),
      applications: @user.applications.order(created_at: :desc),
      stats: calculate_stats
    )
  end

  private

  def calculate_stats
    if @user.client?
      client_stats
    else
      freelancer_stats
    end
  end

  def client_stats
    jobs = @user.jobs
    applications = Application.joins(:job).where(jobs: { user_id: @user.id })

    {
      jobs_posted: jobs.count,
      jobs_open: jobs.where(status: "open").count,
      jobs_closed: jobs.where(status: "closed").count,
      jobs_in_progress: jobs.where(status: "in_progress").count,
      total_applications_received: applications.count,
      pending_applications: applications.where(status: "pending").count,
      accepted_applications: applications.where(status: "accepted").count,
      rejected_applications: applications.where(status: "rejected").count,
      total_budget_posted: jobs.sum(:budget) || 0,
      average_budget: jobs.average(:budget) || 0,
      member_since: @user.created_at
    }
  end

  def freelancer_stats
    applications = @user.applications

    {
      applications_submitted: applications.count,
      applications_pending: applications.where(status: "pending").count,
      applications_accepted: applications.where(status: "accepted").count,
      applications_rejected: applications.where(status: "rejected").count,
      acceptance_rate: calculate_acceptance_rate(applications),
      total_jobs_applied: applications.select(:job_id).distinct.count,
      total_potential_earnings: calculate_potential_earnings(applications),
      member_since: @user.created_at
    }
  end

  def calculate_acceptance_rate(applications)
    total = applications.where.not(status: "pending").count
    return 0.0 if total.zero?

    accepted = applications.where(status: "accepted").count
    ((accepted.to_f / total) * 100).round(1)
  end

  def calculate_potential_earnings(applications)
    applications.where(status: "accepted").joins(:job).sum("jobs.budget") || 0
  end
end
