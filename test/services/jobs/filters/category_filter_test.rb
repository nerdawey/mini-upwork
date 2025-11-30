require "test_helper"

class Jobs::Filters::CategoryFilterTest < ActiveSupport::TestCase
  setup do
    @scope = Job.all
  end

  test "should filter jobs by category" do
    filter = Jobs::Filters::CategoryFilter.new(@scope, "Web Development")
    result = filter.apply
    assert result.all? { |job| job.category == "Web Development" }
  end

  test "should return empty for no matches" do
    filter = Jobs::Filters::CategoryFilter.new(@scope, "NonExistentCategory")
    result = filter.apply
    assert_empty result
  end
end
