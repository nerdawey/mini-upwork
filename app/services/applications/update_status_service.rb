class Applications::UpdateStatusService < BaseService
  def initialize(application, status)
    @application = application
    @status = status
  end

  def call
    if @application.update(status: @status)
      success(application: @application)
    else
      failure(@application.errors)
    end
  end
end
