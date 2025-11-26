class UserPolicy < ApplicationPolicy
  def show?
    user == record
  end

  class Scope < ApplicationPolicy::Scope
    def resolve
      scope.all
    end
  end
end

