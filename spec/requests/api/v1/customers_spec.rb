# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Api::V1::Customers", type: :request do
  let!(:customer) { create(:customer) }
  let(:res) { JSON.parse(response.body) }

  describe "#INDEX-GET /api/v1/customers" do
    it "returns all customers" do
      get "/api/v1/customers"

      puts "Response status: #{response.status}"
      puts "Response body: #{response.body}"
      puts "Response headers: #{response.headers}"
      
      expect(response).to have_http_status(:ok)
      expect(res.first["id"]).to eq(customer.id)
      expect(res.first["first_name"]).to eq(customer.first_name)
      expect(res.first["last_name"]).to eq(customer.last_name)
      expect(res.first["birthdate"]).to eq(customer.birthdate.to_s)
      expect(res.first["phone_number"]).to eq(customer.phone_number)
    end
  end

  describe "#SHOW-GET /api/v1/customers/:id" do
    context "when customer exists" do
      it "returns specific customer" do
        get "/api/v1/customers/#{customer.id}"

        expect(response).to have_http_status(:ok)
        expect(res["id"]).to eq(customer.id)
        expect(res["first_name"]).to eq(customer.first_name)
        expect(res["last_name"]).to eq(customer.last_name)
        expect(res["birthdate"]).to eq(customer.birthdate.to_s)
        expect(res["phone_number"]).to eq(customer.phone_number)
      end
    end

    context "when customer does not exists" do
      it "must not return customer" do
        get "/api/v1/customers/0"

        expect(response).to have_http_status(:not_found)
        expect(res["error"]).to eq("Record not found")
      end
    end
  end

  describe "#CREATE-POST /api/v1/customers" do
    context "when the params are valid" do
      let(:customer_params) { { customer: { first_name: "Maria", last_name: "Dela Cruz", phone_number: "09151235678", birthdate: "1994-03-10" } } }

      it "should successfully creates customer" do
        post "/api/v1/customers", params: customer_params

        expect(res["first_name"]).to eq("Maria")
        expect(res["last_name"]).to eq("Dela Cruz")
        expect(res["phone_number"]).to eq("09151235678")
        expect(res["birthdate"]).to eq(customer_params.dig(:customer)[:birthdate].to_s)
      end
    end

    context "when the params are invalid" do
      before { post "/api/v1/customers", params: customer_params }

      context "when the last_name is blank or nil" do
        let(:customer_params) { { customer: { first_name: "Maria", last_name: "", birthdate: "1994-03-10", phone_number: "09151111111" } } }

        it "must show error" do
          expect(res["error"]).to eq("Last name can't be blank")
        end
      end

      context "when the birthdate is tomorrow" do
        let(:customer_params) { { customer: { first_name: "Maria", last_name: "Dela Cruz", birthdate: Date.today + 1, phone_number: "09151111111" } } }
      
        it "must show birthdate error" do
          expect(res["error"]).to eq("Birthdate must be in the past")
        end
      end

      context "when the phone_number format is wrong" do
        let(:customer_params) { { customer: { first_name: "Maria", last_name: "Dela Cruz", birthdate: "1994-03-10", phone_number: "0915number" } } }

        it "must show phone_number format error" do
          expect(res["error"]).to eq("Phone number is not a valid phone number")
        end
      end
    end
  end

  describe "#UPDATE-PUT /api/v1/customers/:id" do
    let!(:customer2) { create(:customer, phone_number: "09150000000")}

    before { put "/api/v1/customers/#{customer2.id}", params: customer_params }

    context "when the params are valid" do
      let(:customer_params) { { customer: { first_name: "Hiraya" } } }

      it "should update the customer" do
        expect(response).to have_http_status(:ok)
        expect(res["first_name"]).to eq("Hiraya")
      end
    end

    context "when the params are invalid" do
      context "when phone number is taken" do
        let(:customer_params) { { customer: { phone_number: customer.phone_number } } }

        it "should not update the customer" do
          expect(response). to have_http_status(:unprocessable_entity)
          expect(res["error"]).to eq("Phone number has already been taken")
        end
      end
    end
  end

  describe "#DESTROY-DELETE /api/v1/customers/:id" do
    context "when the customer id is correct" do
      it "should successfully be deleted" do
        delete "/api/v1/customers/#{customer.id}"

        expect(response).to have_http_status(:ok)
        expect(res["success"]).to eq("Successfully deleted")
      end
    end

    context "when the customer id is incorrect" do
      it "should show error" do
        delete "/api/v1/customers/0"
        
        expect(response).to have_http_status(:not_found)
        expect(res["error"]).to eq("Record not found")
      end
    end
  end
end
