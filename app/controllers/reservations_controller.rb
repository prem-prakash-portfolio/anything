class ReservationsController < ApplicationController
  skip_forgery_protection

  def reserve
    libro = Libro.find_by(id: params[:id], status: "available")
    # render status: :404 if !libro

    user = User.find_by!(email: params[:email])
    # render status: :404 if !user

    libro.update!(status: "reserved", user: user)
  end
end
