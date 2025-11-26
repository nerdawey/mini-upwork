class Jobs::Filters::StatusFilter < Jobs::Filters::BaseFilter
  protected

  def filter
    @scope.where(status: @value)
  end
end

