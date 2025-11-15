


class ApplicationController < ActionController::API
  include ActionController::Cookies
  include ActionController::Flash

  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  before_action :force_json
  private

  def force_json
    request.format = :json
  end

  def record_not_found(exception)
    render json: { error: exception.message }, status: :not_found
  end
end
