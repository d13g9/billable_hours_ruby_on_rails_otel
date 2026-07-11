class Consultant < ApplicationRecord
    has_many :BillableHour
    has_many :client, through: :BillableHour
end
