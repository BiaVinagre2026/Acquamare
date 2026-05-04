class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :not_found
  rescue_from ActionController::ParameterMissing, with: :bad_request

  private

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
