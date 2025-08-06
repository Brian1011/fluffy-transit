# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
  include RackSessionsFix
  respond_to :json

  private
  def respond_with(current_user, _opts = {})
    if current_user.persisted?
      @token = request.env["warden-jwt_auth.token"]
      render json: {
        status: {
          code: 200,
          message: "Logged in successfully",
          token: @token,
          data: UserSerializer.new(current_user).serializable_hash[:data][:attributes]
        }
      }, status: :ok
    else
      render json: {
        status: { code: 401, message: "User has not been authenticated" }
      }, status: :unauthorized
    end
  end

  def respond_to_on_destroy
    if request.headers["Authorization"].present?
      jwt_payload = JWT.decode(request.headers["Authorization"].split(" ")[1], Rails.application.credentials.devise_jwt_secret_key).first
      current_user = User.find(jwt_payload["sub"])
      if current_user
        log_out_success
      else
        log_out_failure
      end
    else
      log_out_failure
    end
  end

  def log_out_success
    render json: {
      status: { code: 200, message: "Logged out successfully" }
    }, status: :ok
  end

  def log_out_failure
    render json: {
      status: { code: 401, message: "User has not been authenticated" }
    }, status: :unauthorized
  end
end
