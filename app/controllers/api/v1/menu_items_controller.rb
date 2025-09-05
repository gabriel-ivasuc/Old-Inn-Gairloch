class Api::V1::MenuItemsController < ApplicationController
  def index
    menu_items = MenuItem.all
    render json: menu_items
  end

  def show
    menu_item = MenuItem.find(params[:id])
    render json: menu_item
  end

   private

  def record_not_found
    render json: { status: 404, error: 'MenuItem not found' }, status: :not_found
  end
end
