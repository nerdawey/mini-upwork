class Applications::CreateService < BaseService
  def initialize(user, job, params)
    @user = user
    @job = job
    @params = params
  end

  def call
    application = @job.applications.build(@params)
    application.user = @user

    if application.save
      success(application: application)
    else
      failure(application.errors)
    end
  end
end
