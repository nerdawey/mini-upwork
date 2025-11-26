class Jobs::Filters::BaseFilter
  def initialize(scope, value)
    @scope = scope
    @value = value
  end

  def apply
    return @scope if @value.blank?
    filter
  end

  protected

  def filter
    @scope
  end
end

