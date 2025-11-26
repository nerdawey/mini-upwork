class Jobs::Filters::CategoryFilter < Jobs::Filters::BaseFilter
  protected

  def filter
    @scope.where(category: @value)
  end
end

