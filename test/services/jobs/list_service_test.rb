require "test_helper"

class Jobs::ListServiceTest < ActiveSupport::TestCase
  setup do
    @client = users(:client_one)
  end

  test "should return all jobs" do
    result = Jobs::ListService.call(@client)
    assert result.success?
    assert_not_nil result.jobs
    assert result.jobs.any?
  end

  test "should filter by title" do
    result = Jobs::ListService.call(@client, { title: "Web" })
    assert result.success?
    assert result.jobs.all? { |job| job.title.include?("Web") }
  end

  test "should filter by category" do
    result = Jobs::ListService.call(@client, { category: "Web Development" })
    assert result.success?
    assert result.jobs.all? { |job| job.category == "Web Development" }
  end

  test "should filter by status" do
    result = Jobs::ListService.call(@client, { status: "open" })
    assert result.success?
    assert result.jobs.all? { |job| job.status == "open" }
  end

  test "should apply multiple filters" do
    result = Jobs::ListService.call(@client, {
      category: "Web Development",
      status: "open"
    })
    assert result.success?
    assert result.jobs.all? { |job| job.category == "Web Development" && job.status == "open" }
  end

  test "should ignore blank filter values" do
    result = Jobs::ListService.call(@client, { title: "", category: "Web Development" })
    assert result.success?
  end

  test "should ignore unknown filter keys" do
    result = Jobs::ListService.call(@client, { unknown_filter: "value" })
    assert result.success?
  end

  test "should return jobs ordered by created_at desc" do
    result = Jobs::ListService.call(@client)
    jobs = result.jobs.to_a
    timestamps = jobs.map(&:created_at)
    assert_equal timestamps.sort.reverse, timestamps
  end
end
