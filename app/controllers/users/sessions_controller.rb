class Users::SessionsController < Devise::SessionsController
  respond_to :json
  include JwtToken

  # Safely skip CSRF for API
  skip_before_action :verify_authenticity_token, raise: false

  def create
    self.resource = warden.authenticate!(auth_options)
    sign_in(resource_name, resource)
    token = jwt_encode({ user_id: resource.id, email: resource.email })

    render json: {
      status: { code: 200, message: 'Logged in successfully.' },
      data: UserSerializer.new(resource).serializable_hash[:data][:attributes],
      token: token
    }
  rescue StandardError => e
    render json: {
      status: { code: 401, message: 'Invalid email or password.' },
      error: e.message
    }, status: :unauthorized
  end

  def destroy
    signed_out = (Devise.sign_out_all_scopes ? sign_out : sign_out(resource_name))

    render json: {
      status: { code: 200, message: 'Logged out successfully.' }
    }
  end

  private

  # Override the default respond_with method
  def respond_with(resource, _opts = {})
    if resource.persisted?
      token = jwt_encode({ user_id: resource.id, email: resource.email })
      render json: {
        status: { code: 200, message: 'Logged in successfully.' },
        data: UserSerializer.new(resource).serializable_hash[:data][:attributes],
        token: token
      }
    else
      render json: {
        status: { code: 401, message: 'Invalid credentials' }
      }, status: :unauthorized
    end
  end

  def respond_to_on_destroy
    if current_user
      render json: {
        status: 200,
        message: "Logged out successfully"
      }, status: :ok
    else
      render json: {
        status: 401,
        message: "Couldn't find an active session."
      }, status: :unauthorized
    end
  end
end