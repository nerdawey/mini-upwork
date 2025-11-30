require "test_helper"

class Jobs::Filters::TitleFilterTest < ActiveSupport::TestCase
  setup do
    @scope = Job.all
  end

  test "should filter jobs by title" do
    filter = Jobs::Filters::TitleFilter.new(@scope, "Web")
    result = filter.apply
    assert result.all? { |job| job.title.include?("Web") }
  end

  test "should be case insensitive" do
    filter = Jobs::Filters::TitleFilter.new(@scope, "web")
    result = filter.apply
    assert result.any?
  end

  test "should return empty for no matches" do
    filter = Jobs::Filters::TitleFilter.new(@scope, "NonExistentTitle")
    result = filter.apply
    assert_empty result
  end
end
