# frozen_string_literal: true

class Customer < ApplicationRecord
  validates :first_name, :last_name, :birthdate, :phone_number, presence: true
  validates :phone_number, uniqueness: true, format: { with: /\A\+?\d+\z/, message: :invalid }
  validate :birthdate_must_not_be_future

  def birthdate_must_not_be_future
    return if birthdate.blank?

    errors.add(:birthdate, "must be in the past") if birthdate >= Time.zone.today
  end
end
