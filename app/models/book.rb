class Book < ApplicationRecord
  include Creditable
  credit_roles :author

  validates :title, presence: true
  enum status: { want_to_read: 0,  currently_reading: 1, read: 2}
end
