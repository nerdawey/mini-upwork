class JobsController < ApplicationController
  include ServiceResponseHandler

  before_action :authenticate_user!, except: [ :index, :show ]
  before_action :set_job, only: [ :show, :edit, :update, :destroy ]

  def index
    result = Jobs::ListService.new(current_user, filter_params).call
    @jobs = result[:jobs]
    authorize Job
  end

  def show
    authorize @job
  end

  def new
    @job = Job.new
    authorize @job
  end

  def create
    @job = Job.new(job_params)
    authorize @job

    result = Jobs::CreateService.new(current_user, job_params).call

    if result.success?
      @job = result[:job]
      redirect_to @job, notice: "Job was successfully created."
    else
      @job.errors.merge!(result.errors)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    authorize @job
  end

  def update
    authorize @job

    result = Jobs::UpdateService.new(@job, job_params).call

    if result.success?
      redirect_to @job, notice: "Job was successfully updated."
    else
      @job.errors.merge!(result.errors)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize @job

    result = Jobs::DestroyService.new(@job).call

    if result.success?
      redirect_to jobs_path, notice: "Job was successfully deleted."
    else
      redirect_to @job, alert: "Failed to delete job."
    end
  end

  private

  def set_job
    @job = Job.find(params[:id])
  end

  def job_params
    params.require(:job).permit(:title, :description, :category, :budget, :status)
  end

  def filter_params
    params.permit(:title, :category, :status)
  end
end
