require "test_helper"

class Jobs::DestroyServiceTest < ActiveSupport::TestCase
  setup do
    @job = jobs(:web_dev_job)
  end

  test "should destroy job successfully" do
    job_id = @job.id
    result = Jobs::DestroyService.call(@job)
    assert result.success?
    assert_nil Job.find_by(id: job_id)
  end

  test "should destroy associated applications" do
    application = applications(:pending_application)
    application_id = application.id
    Jobs::DestroyService.call(@job)
    assert_nil Application.find_by(id: application_id)
  end
end
