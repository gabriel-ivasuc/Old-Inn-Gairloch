class Api::V1::RestaurantBookingsController < ApplicationController
  def index
    bookings = RestaurantBooking.all
    render json: bookings
  end

  def show
    booking = RestaurantBooking.find(params[:id])
    render json: booking
  end

  def create
    booking = RestaurantBooking.new(booking_params)
    if booking.save
      render json: booking, status: :created
    else
      render json: { errors: booking.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def booking_params
    params.require(:restaurant_booking).permit(:name, :email, :phone, :date, :time, :guests)
  end
end
