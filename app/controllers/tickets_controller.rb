class TicketsController < ApplicationController
  before_action :require_login
  before_action :set_ticket, only: [:show, :edit, :update, :destroy]

  def index
    @tickets = current_workspace.tickets.order(created_at: :desc).includes(:user)
  end

  def show
  end

  def new
    @ticket = current_workspace.tickets.new
  end

  def create
    @ticket = current_workspace.tickets.new(ticket_params.merge(user: current_user))

    if @ticket.save
      ActivityLog.create!(
        workspace: current_workspace,
        user: current_user,
        action: "ticket_created",
        metadata: { ticket_id: @ticket.id, title: @ticket.title }
      )

      SummariseTicketJob.perform_later(@ticket.id)

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @ticket, notice: "Ticket was successfully created." }
      end
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @ticket.update(ticket_params)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @ticket, notice: "Ticket was successfully updated." }
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @ticket.destroy
    redirect_to tickets_path, notice: "Ticket was successfully deleted."
  end

  private

  def set_ticket
    @ticket = current_workspace.tickets.find(params[:id])
  end

  def ticket_params
    params.require(:ticket).permit(:title, :description, :status, :priority)
  end
end
