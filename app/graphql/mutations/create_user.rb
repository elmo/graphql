# Change Migrations to Mutations
module Mutations
  class CreateUser < Mutations::BaseMutation
    argument :name, String, required: true
    argument :email, String, required: true
    argument :password, String, required: true
    
    field :user, Types::UserType, null: true # Changed to true because user is nil on failure
    field :errors, [String], null: false

    def resolve(name:, email:, password:)
      user = User.new(name: name, email: email)
      if user.save
        { user: user, errors: [] }
      else
        # If user.save fails, user is nil, so null: true above is important
        { user: nil, errors: user.errors.full_messages }
      end
    end
  end
end
