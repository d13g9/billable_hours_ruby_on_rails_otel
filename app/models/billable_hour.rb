class BillableHour < ApplicationRecord
  belongs_to :consultant
  belongs_to :client

  validates :start, :ends, presence: true
  validate :start_must_be_before_ends

  def duration_in_hours
   return 0.0 if start.blank? || ends.blank?

   total_hours = (ends - start) / 3600.0

    actual_hours = if total_hours > 6.0
                    total_hours - 1.0
                 else
                   total_hours
                 end

  actual_hours.clamp(0.0, Float::INFINITY)

  end

  private 
    def start_must_be_before_ends
      return if start.blank? || ends.blank?

    if start >= ends
        errors.add(:start,"must be before the end time")
    end
  end
end
