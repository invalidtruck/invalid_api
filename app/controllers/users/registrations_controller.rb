require_relative "../../serializers/user_serializer"


class Users::RegistrationsController < Devise::RegistrationsController
  private
  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        status: { code: 200, message: "Signed up successfully." }.to_json,
        data: UserSerializer.new(resource).serializable_hash[:data][:attributes]
      }, status: :ok
    else
      render json: {
        status: { code: 422, message: "Sign up failed.", errors: resource.errors.full_messages }.to_json
      }, status: :unprocessable_entity
    end
  end
end
