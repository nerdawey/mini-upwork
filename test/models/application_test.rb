require "test_helper"

class ApplicationTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    application = Application.new(
      job: jobs(:design_job),
      user: users(:freelancer_two),
      message: "I am interested in this job",
      status: "pending"
    )
    assert application.valid?
  end

  test "should require message" do
    application = Application.new(
      job: jobs(:web_dev_job),
      user: users(:freelancer_two),
      status: "pending"
    )
    assert_not application.valid?
    assert_includes application.errors[:message], "can't be blank"
  end

  test "should require valid status" do
    application = Application.new(
      job: jobs(:web_dev_job),
      user: users(:freelancer_two),
      message: "Test message",
      status: "invalid_status"
    )
    assert_not application.valid?
    assert_includes application.errors[:status], "is not included in the list"
  end

  test "should accept valid status values" do
    %w[pending accepted rejected].each do |status|
      application = Application.new(
        job: jobs(:design_job),
        user: users(:freelancer_two),
        message: "Test message",
        status: status
      )
      assert application.valid?, "#{status} should be a valid status"
    end
  end

  test "should belong to job" do
    application = applications(:pending_application)
    assert_respond_to application, :job
    assert_equal jobs(:web_dev_job), application.job
  end

  test "should belong to user" do
    application = applications(:pending_application)
    assert_respond_to application, :user
    assert_equal users(:freelancer_one), application.user
  end

  test "should prevent duplicate applications from same user to same job" do
    application = Application.new(
      job: jobs(:web_dev_job),
      user: users(:freelancer_one),
      message: "Another application",
      status: "pending"
    )
    assert_not application.valid?
    assert_includes application.errors[:user_id], "has already applied to this job"
  end

  test "should allow multiple applications to same job from different users" do
    application = Application.new(
      job: jobs(:design_job),
      user: users(:freelancer_two),
      message: "I want to apply",
      status: "pending"
    )
    assert application.valid?
  end

  test "should allow same user to apply to different jobs" do
    application = Application.new(
      job: jobs(:closed_job),
      user: users(:freelancer_one),
      message: "I want to apply",
      status: "pending"
    )
    assert application.valid?
  end
end
