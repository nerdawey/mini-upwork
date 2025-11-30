class JobPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    record.present?
  end

  def create?
    user&.client?
  end

  def new?
    create?
  end

  def update?
    user&.client? && record.user == user
  end

  def edit?
    update?
  end

  def destroy?
    user&.client? && record.user == user
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.all
    end
  end
end

