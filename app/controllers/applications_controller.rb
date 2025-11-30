class ApplicationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_job, only: [ :new, :create ]
  before_action :set_application, only: [ :show ]

  def index
    @job = Job.find(params[:job_id]) if params[:job_id].present?
    result = Applications::ListService.new(current_user, @job).call
    @applications = result[:applications]
  end

  def show
    authorize @application, policy_class: JobApplicationPolicy
  end

  def new
    @application = @job.applications.build(user: current_user)
    authorize @application, policy_class: JobApplicationPolicy
  end

  def create
    @application = @job.applications.build(application_params)
    authorize @application, policy_class: JobApplicationPolicy

    result = Applications::CreateService.new(current_user, @job, application_params).call

    if result.success?
      redirect_to job_path(@job), notice: "Application submitted successfully!"
    else
      @application.errors.merge!(result.errors)
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @application = Application.find(params[:id])
    authorize @application, policy_class: JobApplicationPolicy

    status = params[:application]&.dig(:status) || params[:status]
    result = Applications::UpdateStatusService.new(@application, status).call

    if result.success?
      if params[:job_id].present?
        redirect_to job_applications_path(@application.job), notice: "Application status updated successfully!"
      else
        redirect_to application_path(@application), notice: "Application status updated successfully!"
      end
    else
      redirect_to @application, alert: "Failed to update application status."
    end
  end

  private

  def pundit_policy_class
    JobApplicationPolicy
  end

  def set_job
    @job = Job.find(params[:job_id])
  end

  def set_application
    @application = Application.find(params[:id])
  end

  def application_params
    params.require(:application).permit(:message, :cv)
  end
end
