class Api::V1::SpecialsController < ApplicationController
  def index
    specials = Special.all
    render json: specials
  end

  def show
    special = Special.find(params[:id])
    render json: special
  end
end
