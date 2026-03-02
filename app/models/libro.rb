class Libro < ApplicationRecord
  belongs_to :user, optional: true

  enum :status, available: "available", reserved: "reserved", default: :available
end
