class FooCredentials
  include StoreModel::Model

  discriminator_attribute :type, value: "Foo"

  attribute :url, :string
  attribute :apikey, :string
end

class BarCredentials
  include StoreModel::Model

  discriminator_attribute :type, value: "Bar"

  attribute :url, :string
end

Credentials = StoreModel.union([ FooCredentials, BarCredentials ], discriminator: "type")

class Connection < ApplicationRecord
  attribute :credentials, Credentials.to_type
end
