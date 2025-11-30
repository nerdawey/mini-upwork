require "test_helper"

class Jobs::CreateServiceTest < ActiveSupport::TestCase
  setup do
    @client = users(:client_one)
    @params = {
      title: "New Job",
      description: "Job Description",
      category: "Web Development",
      budget: 5000.00,
      status: "open"
    }
  end

  test "should create job successfully" do
    result = Jobs::CreateService.call(@client, @params)
    assert result.success?
    assert_not_nil result.job
    assert_equal "New Job", result.job.title
    assert_equal @client, result.job.user
  end

  test "should return failure with invalid params" do
    invalid_params = @params.merge(title: "")
    result = Jobs::CreateService.call(@client, invalid_params)
    assert_not result.success?
    assert_not_nil result.errors
  end

  test "should associate job with user" do
    result = Jobs::CreateService.call(@client, @params)
    assert_equal @client.id, result.job.user_id
  end
end
