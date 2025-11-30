require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    user = User.new(
      email: "test@example.com",
      password: "password123",
      role: "client"
    )
    assert user.valid?
  end

  test "should require role" do
    user = User.new(
      email: "test@example.com",
      password: "password123",
      role: nil
    )
    assert_not user.valid?
    assert_includes user.errors[:role], "can't be blank"
  end

  test "should require valid role" do
    user = User.new(
      email: "test@example.com",
      password: "password123",
      role: "invalid_role"
    )
    assert_not user.valid?
    assert_includes user.errors[:role], "is not included in the list"
  end

  test "client? should return true for client role" do
    user = users(:client_one)
    assert user.client?
  end

  test "client? should return false for freelancer role" do
    user = users(:freelancer_one)
    assert_not user.client?
  end

  test "freelancer? should return true for freelancer role" do
    user = users(:freelancer_one)
    assert user.freelancer?
  end

  test "freelancer? should return false for client role" do
    user = users(:client_one)
    assert_not user.freelancer?
  end

  test "should have many jobs" do
    user = users(:client_one)
    assert_respond_to user, :jobs
  end

  test "should have many applications" do
    user = users(:freelancer_one)
    assert_respond_to user, :applications
  end

  test "should destroy associated jobs when user is destroyed" do
    user = users(:client_one)
    job = user.jobs.create!(
      title: "Test Job",
      description: "Test Description",
      category: "Test",
      budget: 1000.00,
      status: "open"
    )
    job_id = job.id
    user.destroy
    assert_nil Job.find_by(id: job_id)
  end

  test "should destroy associated applications when user is destroyed" do
    user = users(:freelancer_two)
    job = jobs(:design_job)
    application = user.applications.create!(
      job: job,
      message: "Test message",
      status: "pending"
    )
    application_id = application.id
    user.destroy
    assert_nil Application.find_by(id: application_id)
  end
end
