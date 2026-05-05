class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :not_found
  rescue_from ActionController::ParameterMissing, with: :bad_request

  TOKEN_MAX_AGE = 7.days

  private

  def current_customer
    return @current_customer if defined?(@current_customer)

    @current_customer = begin
      token = request.headers["Authorization"].to_s.remove("Bearer ").presence
      if token.blank?
        nil
      else
        payload = Rails.application.message_verifier(:customer_auth).verify(token)
        issued_at = Time.zone.parse(payload.fetch("issued_at"))

        if issued_at < TOKEN_MAX_AGE.ago
          nil
        else
          Customer.active.find(payload.fetch("customer_id"))
        end
      end
    rescue ActiveSupport::MessageVerifier::InvalidSignature, KeyError, ActiveRecord::RecordNotFound
      nil
    end
  end

  def require_customer!
    return if current_customer

    render json: { error: "Login obrigatório" }, status: :unauthorized
  end

  def current_admin
    return @current_admin if defined?(@current_admin)

    @current_admin = begin
      token = request.headers["Authorization"].to_s.remove("Bearer ").presence
      if token.blank?
        nil
      else
        payload = Rails.application.message_verifier(:admin_auth).verify(token)
        issued_at = Time.zone.parse(payload.fetch("issued_at"))

        if issued_at < TOKEN_MAX_AGE.ago
          nil
        else
          AdminUser.active.find(payload.fetch("admin_id"))
        end
      end
    rescue ActiveSupport::MessageVerifier::InvalidSignature, KeyError, ActiveRecord::RecordNotFound
      nil
    end
  end

  def require_admin!
    return if current_admin

    render json: { error: "Login admin obrigatório" }, status: :unauthorized
  end

  def customer_token(customer)
    Rails.application.message_verifier(:customer_auth).generate(
      {
        "customer_id" => customer.id,
        "issued_at" => Time.current.iso8601
      }
    )
  end

  def admin_token(admin)
    Rails.application.message_verifier(:admin_auth).generate(
      {
        "admin_id" => admin.id,
        "issued_at" => Time.current.iso8601
      }
    )
  end

  def not_found(error)
    render json: { error: "Recurso não encontrado", detail: error.message }, status: :not_found
  end

  def bad_request(error)
    render json: { error: "Parâmetros inválidos", detail: error.message }, status: :bad_request
  end

  def validation_error(record)
    render json: { error: "Validação falhou", details: record.errors.full_messages }, status: :unprocessable_entity
  end
end
