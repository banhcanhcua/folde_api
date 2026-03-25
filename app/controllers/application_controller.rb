class ApplicationController < ActionController::API
    include Pundit::Authorization

    rescue_from Pundit::NotAuthorizedError do
        render json: { error: 'You are not authorized to perform this action.' }, status: :forbidden
    end

    def current_user
        User.first
    end
end
