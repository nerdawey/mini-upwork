class Jobs::ListService < BaseService
  FILTER_STRATEGIES = {
    title: Jobs::Filters::TitleFilter,
    category: Jobs::Filters::CategoryFilter,
    status: Jobs::Filters::StatusFilter
  }.freeze

  def initialize(user = nil, filters = {})
    @user = user
    @filters = filters.is_a?(Hash) ? filters : filters.to_h
  end

  def call
    jobs = Job.all
    jobs = apply_filters(jobs)
    success(jobs: jobs.order(created_at: :desc))
  end

  private

  def apply_filters(scope)
    @filters.reduce(scope) do |current_scope, (key, value)|
      next current_scope if value.blank?
      
      strategy = FILTER_STRATEGIES[key.to_sym]
      next current_scope unless strategy

      strategy.new(current_scope, value).apply
    end
  end
end
