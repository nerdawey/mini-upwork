require "test_helper"

class Users::ProfileServiceTest < ActiveSupport::TestCase
  setup do
    @client = users(:client_one)
    @freelancer = users(:freelancer_one)
  end

  test "should return user profile data for client" do
    result = Users::ProfileService.call(@client)
    assert result.success?
    assert_equal @client, result.user
    assert_not_nil result.jobs
    assert_not_nil result.applications
    assert_not_nil result.stats
  end

  test "should return user profile data for freelancer" do
    result = Users::ProfileService.call(@freelancer)
    assert result.success?
    assert_equal @freelancer, result.user
    assert_not_nil result.jobs
    assert_not_nil result.applications
    assert_not_nil result.stats
  end

  test "should calculate correct stats for client" do
    result = Users::ProfileService.call(@client)
    stats = result.stats
    assert_equal @client.jobs.count, stats[:jobs_posted]
    assert_equal @client.jobs.where(status: "open").count, stats[:jobs_open]
    assert_equal @client.jobs.where(status: "closed").count, stats[:jobs_closed]
    assert_equal @client.jobs.where(status: "in_progress").count, stats[:jobs_in_progress]
    assert_not_nil stats[:total_budget_posted]
    assert_not_nil stats[:average_budget]
    assert_not_nil stats[:member_since]
  end

  test "should calculate correct stats for freelancer" do
    result = Users::ProfileService.call(@freelancer)
    stats = result.stats
    assert_equal @freelancer.applications.count, stats[:applications_submitted]
    assert_equal @freelancer.applications.where(status: "pending").count, stats[:applications_pending]
    assert_equal @freelancer.applications.where(status: "accepted").count, stats[:applications_accepted]
    assert_equal @freelancer.applications.where(status: "rejected").count, stats[:applications_rejected]
    assert_not_nil stats[:acceptance_rate]
    assert_not_nil stats[:total_jobs_applied]
    assert_not_nil stats[:total_potential_earnings]
    assert_not_nil stats[:member_since]
  end

  test "should order jobs by created_at desc" do
    result = Users::ProfileService.call(@client)
    jobs = result.jobs.to_a
    timestamps = jobs.map(&:created_at)
    assert_equal timestamps.sort.reverse, timestamps
  end

  test "should order applications by created_at desc" do
    result = Users::ProfileService.call(@freelancer)
    applications = result.applications.to_a
    timestamps = applications.map(&:created_at)
    assert_equal timestamps.sort.reverse, timestamps
  end
end
