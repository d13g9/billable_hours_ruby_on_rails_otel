class BillableHoursController < ApplicationController
  before_action :set_billable_hour, only: [:destroy, :edit, :update, :clone]

  def index
       @billable_hours = BillableHour.includes(:client, :consultant).all
  end

  def edit
  end
  
  def update
  end


  def clone
    original = BillableHour.find(params[:id])

     @billable_hour = BillableHour.new(
        consultant: original.consultant,
        client: original.client
    )

     @clients = Client.order(:name)
    @consultants = Consultant.order(:name)

  end
  def new
      if params[:delay].present?
        sleep params[:delay].to_i
      end
      
    @billable_hour = BillableHour.new
    
    # Load all records for the dropdown fields
    @clients = Client.order(:name)
    @consultants = Consultant.order(:name)
  end

  def create
    @billable_hour = BillableHour.new(billable_hour_params)

    if @billable_hour.save
      # Redirect back to index with a 303 status (required for Rails 7 Turbo)
      redirect_to billable_hours_path, notice: "Hours logged successfully.", status: :see_other
    else
      # If validation fails, reload dropdown data and re-render form
      @clients = Client.order(:name)
      @consultants = Consultant.order(:name)
      render :new, status: :unprocessable_entity
    end
  end 

  def destroy
   @billable_hour.destroy
   redirect_to billable_hours_path, notice: "Billable hour deleted successfully."
  end
  
  private

  def billable_hour_params
    # Permit foreign keys along with your start and ends datetime fields
    params.require(:billable_hour).permit(:client_id, :consultant_id, :start, :ends)
  end

  def set_billable_hour
    @billable_hour = BillableHour.find(params[:id])
  end

  
end
