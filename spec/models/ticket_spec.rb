require 'rails_helper'

RSpec.describe Ticket, type: :model do
  let(:valid_attributes) do
    {
      title: "Ticket1",
      description: "ticket Management System",
      status: "New",
      due_date: Date.today + 14.days,
      tags: "feature,enhancement"
    }
  end

  describe "validations" do
    it "is valid with valid attributes" do
      ticket = Ticket.new(valid_attributes)
      expect(ticket).to be_valid
    end

    it "is invalid without a title" do
      ticket = Ticket.new(valid_attributes.merge(title: nil))
      expect(ticket).not_to be_valid
      expect(ticket.errors[:title]).to include("can't be blank")
    end

    it "is invalid with status outside STATUS_OPTIONS" do
      ticket = Ticket.new(valid_attributes.merge(status: "Open"))
      expect(ticket).not_to be_valid
      expect(ticket.errors[:status]).to include(
                                          "Then given value must be in given status list values: New, In Progress, Blocked, Completed"
                                        )
    end

    it "is invalid if description exceeds 1000 chars" do
      ticket = Ticket.new(valid_attributes.merge(description: "a" * 1001))
      expect(ticket).not_to be_valid
      expect(ticket.errors[:description]).to include("must not exceed 1000 characters")
    end
  end

  describe "CRUD operations" do
    it "creates a ticket" do
      ticket = Ticket.create!(valid_attributes)
      expect(Ticket.find(ticket.id)).to eq(ticket)
    end

    it "reads a ticket" do
      ticket = Ticket.create!(valid_attributes)
      fetched = Ticket.find(ticket.id)
      expect(fetched.title).to eq("Ticket1")
    end

    it "updates a ticket" do
      ticket = Ticket.create!(valid_attributes)
      ticket.update!(status: "In Progress")
      updated = Ticket.find(ticket.id)
      expect(updated.status).to eq("In Progress")
    end

    it "deletes a ticket" do
      ticket = Ticket.create!(valid_attributes)
      expect { ticket.destroy }.to change { Ticket.count }.by(-1)
    end
  end
end
