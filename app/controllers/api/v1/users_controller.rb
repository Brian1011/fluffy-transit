class Api::V1::UsersController < ApplicationController
  before_action :authenticate_user!

  def show
    render json: {
      status: {
        code: 200,
        message: "User found",
        data: UserSerializer.new(current_user).serializable_hash[:data][:attributes]
      }
    }, status: :ok
  end

  private
  def user_params
    params.require(:user).permit(:name, :email, :password)
  end
end
