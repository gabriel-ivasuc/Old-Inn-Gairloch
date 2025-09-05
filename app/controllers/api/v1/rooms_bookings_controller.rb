class Api::V1::RoomsBookingsController < ApplicationController
  def index
    bookings = RoomBooking.all
    render json: bookings
  end

  def show
    booking = RoomBooking.find(params[:id])
    render json: booking
  end

  def create
    booking = RoomBooking.new(booking_params)
    if booking.save
      render json: booking, status: :created
    else
      render json: { errors: booking.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def booking_params
    params.require(:room_booking).permit(:room_id, :name, :email, :check_in, :check_out, :guests)
  end
end
