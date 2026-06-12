json.extract! item, :id, :title, :description, :price, :condition, :created_at, :updated_at
json.url item_url(item, format: :json)
