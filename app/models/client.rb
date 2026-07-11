class Client < ApplicationRecord
    has_many :BillableHour
    has_many :consultant, through: :BillableHour
    validates  :name, presence: true
end
