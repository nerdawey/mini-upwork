class Jobs::DestroyService < BaseService
  def initialize(job)
    @job = job
  end

  def call
    if @job.destroy
      success
    else
      failure(@job.errors)
    end
  end
end
