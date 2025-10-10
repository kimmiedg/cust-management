# frozen_string_literal: true

module Api
  module V1
    class BaseController < ApplicationController
      rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
      rescue_from ActiveRecord::RecordInvalid, with: :render_unprocessable_entity
      rescue_from ActionController::ParameterMissing, with: :render_bad_request

      private

      def render_not_found
        render json: { error: "Record not found" }, status: :not_found
      end

      def render_unprocessable_entity(e)
        render json: { error: e.record.errors.full_messages.join(", ") }, status: :unprocessable_entity
      end

      def render_bad_request(e)
        render json: { error: e.message || "Bad request" }, status: :bad_request
      end
    end
  end
end
