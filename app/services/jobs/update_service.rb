class Jobs::UpdateService < BaseService
  def initialize(job, params)
    @job = job
    @params = params
  end

  def call
    if @job.update(@params)
      success(job: @job)
    else
      failure(@job.errors)
    end
  end
end
