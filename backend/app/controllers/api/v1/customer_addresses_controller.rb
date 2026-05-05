module Api
  module V1
    class CustomerAddressesController < ApplicationController
      before_action :require_customer!
      before_action :set_address, only: %i[show update destroy]

      def index
        render json: {
          data: current_customer.customer_addresses.ordered.map { |address| CustomerAddressSerializer.render(address) }
        }
      end

      def show
        render json: { data: CustomerAddressSerializer.render(@address) }
      end

      def create
        address = current_customer.customer_addresses.new(address_params)
        address.default_address = true if current_customer.customer_addresses.none?

        if address.save
          render json: { data: CustomerAddressSerializer.render(address) }, status: :created
        else
          validation_error(address)
        end
      end

      def update
        if @address.update(address_params)
          render json: { data: CustomerAddressSerializer.render(@address) }
        else
          validation_error(@address)
        end
      end

      def destroy
        @address.destroy!
        head :no_content
      end

      private

      def set_address
        @address = current_customer.customer_addresses.find(params[:id])
      end

      def address_params
        params.require(:address).permit(
          :label,
          :recipient_name,
          :phone,
          :zip_code,
          :street,
          :number,
          :complement,
          :neighborhood,
          :city,
          :state,
          :country,
          :default_address
        )
      end
    end
  end
end
