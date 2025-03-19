# app/graphql/types/query_type.rb
module Types
  class QueryType < Types::BaseObject
    field :products, [Types::ProductType], null: false,
          description: "Returns a list of products with their stock and price"
    
    def products
      Product.all.select(:id, :name, :price, :stock)
    end
  end
end