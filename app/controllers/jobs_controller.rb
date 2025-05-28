class JobsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create
    @job = Job.new(job_params)

    if @job.save
      render 'jobs/create'
    end
  end

  def show
    @job = Job.find_by(id: params[:id])

    if @job
      render 'jobs/create'
    else
      render plain: "Job not Found"
    end
  end

  def index
    @jobs = Job.all

    render "jobs/index"
  end

  private

  def job_params
    params.permit(
      :url,
      :employer_name,
      :employer_description,
      :job_title,
      :job_description,
      :year_of_experience,
      :education_requirement,
      :industry,
      :base_salary,
      :employment_type_id
    )
  end
end
