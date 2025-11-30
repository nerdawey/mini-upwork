class BaseService
  def self.call(*args, **kwargs)
    new(*args, **kwargs).call
  end

  protected

  def success(data = {})
    ServiceResult.new(success: true, **data)
  end

  def failure(errors, data = {})
    ServiceResult.new(success: false, errors: errors, **data)
  end
end

class ServiceResult
  attr_reader :success, :errors

  def initialize(success:, errors: nil, **data)
    @success = success
    @errors = errors
    data.each do |key, value|
      instance_variable_set("@#{key}", value)
      define_singleton_method(key) { instance_variable_get("@#{key}") }
    end
  end

  def success?
    @success
  end

  def failure?
    !@success
  end

  def [](key)
    instance_variable_get("@#{key}")
  end

  def data
    instance_variables.each_with_object({}) do |var, hash|
      key = var.to_s.delete("@").to_sym
      hash[key] = instance_variable_get(var) unless [ :success, :errors ].include?(key)
    end
  end
end
