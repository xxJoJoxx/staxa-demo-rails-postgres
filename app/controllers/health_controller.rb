class HealthController < ApplicationController
  def show
    ActiveRecord::Base.connection.execute("SELECT 1")
    render json: { status: "ok" }, status: :ok
  rescue StandardError
    render json: { status: "error", message: "Database connection failed" }, status: :service_unavailable
  end
end
