class Jobs::Filters::TitleFilter < Jobs::Filters::BaseFilter
  protected

  def filter
    @scope.where("title LIKE ?", "%#{@value}%")
  end
end

