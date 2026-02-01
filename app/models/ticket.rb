class Ticket < ApplicationRecord

  STATUS_OPTIONS = ["New", "In Progress", "Blocked", "Completed"].freeze
  PRIORITY_OPTIONS = ["Low", "Medium", "High", "Critical"].freeze

  validates :title, presence: true

  validates :description, length: { maximum: 1000,
                                    too_long: "must not exceed %{count} characters" }, allow_blank: true

  validates :status, presence: true
  validate :status_inclusion

  validates :due_date, presence: true
  validate  :due_date_cannot_be_in_the_past

  scope :search, ->(query) {
    q = "%#{query}%"
    .where(
      "tickets.title LIKE :q
     OR tickets.description LIKE :q
     OR tickets.status LIKE :q",
      q: q
    )
  }

  private

  def due_date_cannot_be_in_the_past
    return if due_date.blank?
    if due_date < Date.today
      errors.add(:due_date, "can't be in the past")
    end
  end

  def status_inclusion
    return if status.blank? # skip if empty (presence already handled)

    unless STATUS_OPTIONS.include?(status)
      errors.add(:status, "Then given value must be in given status list values: #{STATUS_OPTIONS.join(', ')}")
    end
  end

  def priority_inclusion
    return if priority.blank? # skip if empty (presence already handled)

    unless PRIORITY_OPTIONS.include?(priority)
      errors.add(:priority, "Then given value must be in given priority list values: #{PRIORITY_OPTIONS.join(', ')}")
    end
  end

end