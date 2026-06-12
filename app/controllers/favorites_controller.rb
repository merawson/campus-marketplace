class FavoritesController < ApplicationController
  before_action :require_login

  def index
    @favorites = current_user.favorites
  end

  def create
    @item = Item.find(params[:item_id])
    current_user.favorites.create(item: @item)

    redirect_to @item, notice: "Item added to wishlist."
  end

  def destroy
    @favorite = current_user.favorites.find(params[:id])
    @favorite.destroy

    redirect_to favorites_path, notice: "Item removed from wishlist."
  end
end
