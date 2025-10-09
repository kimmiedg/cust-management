# frozen_string_literal: true

require "rails_helper"

RSpec.describe Customer, type: :model do
  let(:customer) { build(:customer) }
  let(:customer2) { create(:customer) }

  describe "validations" do
    context "when first_name is blank or nil" do
      before { customer.first_name = "" }

      it "is not valid" do
        expect(customer).not_to be_valid
        expect(customer.errors[:first_name]).to include("can't be blank")
      end
    end

    context "when last_name is blank or nil" do
      before { customer.last_name = nil }

      it "is not valid" do
        expect(customer).not_to be_valid
        expect(customer.errors[:last_name]).to include("can't be blank")
      end
    end

    context "when birthdate is invalid" do
      context "when birthdate is random string" do
        before { customer.birthdate = "im a date" }

        it "is not valid" do
          expect(customer).not_to be_valid
          expect(customer.errors[:birthdate]).to include("can't be blank")
        end
      end

      context "when birthdate is tomorrow or future" do
        before { customer.birthdate = Date.tomorrow }

        it "is not valid" do
          expect(customer).not_to be_valid
          expect(customer.errors[:birthdate]).to include("must be in the past")
        end
      end
    end

    context "when phone_number is invalid" do
      context "when phone_number format is invalid" do
        before { customer.phone_number = "123phonenumber" }

        it "is not valid" do
          expect(customer).not_to be_valid
          expect(customer.errors[:phone_number]).to include("is not a valid phone number")
        end
      end

      context "when phone_number is not unique" do
        before { customer.phone_number = customer2.phone_number }

        it "is not valid" do
          expect(customer).not_to be_valid
          expect(customer.errors[:phone_number]).to include("has already been taken")
        end
      end
    end
  end
end
