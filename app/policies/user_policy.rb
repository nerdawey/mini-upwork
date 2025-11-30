class UserPolicy < ApplicationPolicy
  def show?
    user == record
  end

  def edit?
    user == record
  end

  def update?
    user == record
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.all
    end
  end
end
