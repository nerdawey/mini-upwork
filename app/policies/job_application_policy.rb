class JobApplicationPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    user.present? && (record.user == user || (record.job.user == user && user.client?))
  end

  def create?
    user&.freelancer?
  end

  def new?
    create?
  end

  def update?
    user&.client? && record.job.user == user
  end

  def edit?
    update?
  end

  def destroy?
    record.user == user
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      if user&.client?
        scope.joins(:job).where(jobs: { user_id: user.id })
      elsif user&.freelancer?
        scope.where(user_id: user.id)
      else
        scope.none
      end
    end
  end
end
