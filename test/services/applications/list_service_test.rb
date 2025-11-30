require "test_helper"

class Applications::ListServiceTest < ActiveSupport::TestCase
  setup do
    @client = users(:client_one)
    @freelancer = users(:freelancer_one)
    @job = jobs(:web_dev_job)
  end

  test "should return job applications for client" do
    result = Applications::ListService.call(@client, @job)
    assert result.success?
    assert_not_nil result.applications
    assert result.applications.all? { |app| app.job == @job }
  end

  test "should return user applications for freelancer" do
    result = Applications::ListService.call(@freelancer)
    assert result.success?
    assert_not_nil result.applications
    assert result.applications.all? { |app| app.user == @freelancer }
  end

  test "should return empty for client viewing other client's job" do
    other_client = users(:client_two)
    result = Applications::ListService.call(other_client, @job)
    assert result.success?
    assert_empty result.applications
  end

  test "should return freelancer applications when job provided but user is freelancer" do
    other_job = jobs(:closed_job)
    result = Applications::ListService.call(@freelancer, other_job)
    assert result.success?
    assert result.applications.all? { |app| app.user == @freelancer }
  end

  test "should order applications by created_at desc" do
    result = Applications::ListService.call(@client, @job)
    applications = result.applications.to_a
    timestamps = applications.map(&:created_at)
    assert_equal timestamps.sort.reverse, timestamps
  end
end
