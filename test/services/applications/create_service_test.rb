require "test_helper"

class Applications::CreateServiceTest < ActiveSupport::TestCase
  setup do
    @freelancer = users(:freelancer_two)
    @job = jobs(:design_job)
    @params = {
      message: "I am interested in this position",
      status: "pending"
    }
  end

  test "should create application successfully" do
    result = Applications::CreateService.call(@freelancer, @job, @params)
    assert result.success?
    assert_not_nil result.application
    assert_equal @freelancer, result.application.user
    assert_equal @job, result.application.job
  end

  test "should return failure with invalid params" do
    invalid_params = @params.merge(message: "")
    result = Applications::CreateService.call(@freelancer, @job, invalid_params)
    assert_not result.success?
    assert_not_nil result.errors
  end

  test "should prevent duplicate applications" do
    Applications::CreateService.call(@freelancer, @job, @params)
    result = Applications::CreateService.call(@freelancer, @job, @params)
    assert_not result.success?
    assert_not_nil result.errors
  end
end
