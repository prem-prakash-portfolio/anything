require "test_helper"

class ReservationsControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end
  test "reserve available book" do
    libro = Libro.create(name: "My book")
    assert libro.status == "available"
    user = User.create(email: "myemail@domain.com")
    post "/books/#{libro.id}/reserve", params: {email: user.email}
    assert libro.reload.status == "reserved"
    assert libro.reload.user.id == user.id
  end
end
