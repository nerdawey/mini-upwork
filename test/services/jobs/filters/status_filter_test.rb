require "test_helper"

class Jobs::Filters::StatusFilterTest < ActiveSupport::TestCase
  setup do
    @scope = Job.all
  end

  test "should filter jobs by status" do
    filter = Jobs::Filters::StatusFilter.new(@scope, "open")
    result = filter.apply
    assert result.all? { |job| job.status == "open" }
  end

  test "should filter by closed status" do
    filter = Jobs::Filters::StatusFilter.new(@scope, "closed")
    result = filter.apply
    assert result.all? { |job| job.status == "closed" }
  end

  test "should return empty for no matches" do
    filter = Jobs::Filters::StatusFilter.new(@scope, "in_progress")
    result = filter.apply
    assert result.all? { |job| job.status == "in_progress" }
  end
end
