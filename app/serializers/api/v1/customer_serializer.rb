module Api
  module V1
    class CustomerSerializer < ActiveModel::Serializer
      attributes :id,
                 :first_name,
                 :last_name,
                 :birthdate,
                 :phone_number
    end
  end
end
