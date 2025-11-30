require "test_helper"

class Applications::UpdateStatusServiceTest < ActiveSupport::TestCase
  setup do
    @application = applications(:pending_application)
  end

  test "should update status to accepted" do
    result = Applications::UpdateStatusService.call(@application, "accepted")
    assert result.success?
    assert_equal "accepted", result.application.status
  end

  test "should update status to rejected" do
    result = Applications::UpdateStatusService.call(@application, "rejected")
    assert result.success?
    assert_equal "rejected", result.application.status
  end

  test "should return failure with invalid status" do
    result = Applications::UpdateStatusService.call(@application, "invalid_status")
    assert_not result.success?
    assert_not_nil result.errors
  end
end
