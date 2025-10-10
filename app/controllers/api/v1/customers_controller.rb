# frozen_string_literal: true

module Api
  module V1
    class CustomersController < Api::V1::BaseController
      before_action :set_customer, only: [ :show, :update, :destroy ]

      def index
        customers = Customer.all
        render json: customers, status: :ok
      end

      def show
        render json: @customer, status: :ok
      end

      def create
        customer = Customer.new(customer_params)

        if customer.save
          render json: customer, status: :ok
        else
          render json: { error: customer.errors.full_messages.join(", ") }, status: :unprocessable_entity
        end
      end

      def update
        if @customer.update(customer_params)
          render json: @customer, status: :ok
        else
          render json: { error: @customer.errors.full_messages.join(", ") }, status: :unprocessable_entity
        end
      end

      def destroy
        if @customer.destroy
          render json: { success: "Successfully deleted" }, status: :ok
        else
          render json: { error: @customer.errors.full_messages.join(", ") }, status: :unprocessable_entity
        end
      end

      private

      def set_customer
        @customer = Customer.find(params[:id])
      end

      def customer_params
        params.require(:customer).permit(:first_name, :last_name, :birthdate, :phone_number)
      end
    end
  end
end
