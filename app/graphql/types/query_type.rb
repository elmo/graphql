# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
     # get all users
     field :users, [ Types::UserType ], null: false

     def users
       User.all
     end

     field :user, Types::UserType, null: false do
       argument :id, ID, required: true
     end
  end
end
