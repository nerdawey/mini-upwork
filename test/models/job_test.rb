require "test_helper"

class JobTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    job = Job.new(
      title: "Test Job",
      description: "Test Description",
      category: "Web Development",
      budget: 1000.00,
      status: "open",
      user: users(:client_one)
    )
    assert job.valid?
  end

  test "should require title" do
    job = Job.new(
      description: "Test Description",
      status: "open",
      user: users(:client_one)
    )
    assert_not job.valid?
    assert_includes job.errors[:title], "can't be blank"
  end

  test "should require description" do
    job = Job.new(
      title: "Test Job",
      status: "open",
      user: users(:client_one)
    )
    assert_not job.valid?
    assert_includes job.errors[:description], "can't be blank"
  end

  test "should require valid status" do
    job = Job.new(
      title: "Test Job",
      description: "Test Description",
      status: "invalid_status",
      user: users(:client_one)
    )
    assert_not job.valid?
    assert_includes job.errors[:status], "is not included in the list"
  end

  test "should accept valid status values" do
    %w[open closed in_progress].each do |status|
      job = Job.new(
        title: "Test Job",
        description: "Test Description",
        status: status,
        user: users(:client_one)
      )
      assert job.valid?, "#{status} should be a valid status"
    end
  end

  test "should belong to user" do
    job = jobs(:web_dev_job)
    assert_respond_to job, :user
    assert_equal users(:client_one), job.user
  end

  test "should have many applications" do
    job = jobs(:web_dev_job)
    assert_respond_to job, :applications
  end

  test "should destroy associated applications when job is destroyed" do
    job = jobs(:design_job)
    application = job.applications.create!(
      user: users(:freelancer_two),
      message: "Test message",
      status: "pending"
    )
    application_id = application.id
    job.destroy
    assert_nil Application.find_by(id: application_id)
  end
end
