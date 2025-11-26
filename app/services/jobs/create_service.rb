class Jobs::CreateService < BaseService
  def initialize(user, params)
    @user = user
    @params = params
  end

  def call
    job = @user.jobs.build(@params)

    if job.save
      success(job: job)
    else
      failure(job.errors)
    end
  end
end
