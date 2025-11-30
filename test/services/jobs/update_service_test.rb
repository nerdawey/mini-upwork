require "test_helper"

class Jobs::UpdateServiceTest < ActiveSupport::TestCase
  setup do
    @job = jobs(:web_dev_job)
  end

  test "should update job successfully" do
    params = { title: "Updated Title" }
    result = Jobs::UpdateService.call(@job, params)
    assert result.success?
    assert_equal "Updated Title", result.job.title
  end

  test "should return failure with invalid params" do
    params = { title: "" }
    result = Jobs::UpdateService.call(@job, params)
    assert_not result.success?
    assert_not_nil result.errors
  end

  test "should update multiple attributes" do
    params = {
      title: "New Title",
      description: "New Description",
      status: "closed"
    }
    result = Jobs::UpdateService.call(@job, params)
    assert result.success?
    assert_equal "New Title", result.job.title
    assert_equal "New Description", result.job.description
    assert_equal "closed", result.job.status
  end
end
