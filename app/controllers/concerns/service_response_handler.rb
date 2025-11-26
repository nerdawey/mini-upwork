module ServiceResponseHandler
  extend ActiveSupport::Concern

  private

  def handle_service_response(result, success_path:, failure_view:, resource: nil)
    if result.success?
      redirect_to success_path, notice: success_message
    else
      (resource || instance_variable_get("@#{controller_name.singularize}")).errors.merge!(result.errors)
      render failure_view, status: :unprocessable_entity
    end
  end

  def success_message
    action_name == "create" ? "#{resource_name.humanize} was successfully created." :
    action_name == "update" ? "#{resource_name.humanize} was successfully updated." :
    "#{resource_name.humanize} was successfully deleted."
  end

  def resource_name
    controller_name.singularize
  end
end

