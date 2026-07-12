class LiftTypesController < ApplicationController

  before_action :set_lift_type, only: [:show, :edit, :update, :destroy]

  def index
    @lift_types = LiftType.all
  end

  def show
  end

  def new
    @lift_types = LiftType.new
  end

  def create
    lift_type = LiftType.create(lift_type_params)
    if lift_type.persisted?
      redirect_to :lift_types, notice: "Lift type successfully created."
    else
      redirect_to :lift_types, notice: "Lift type not successfully created."
    end

  end

  def edit

  end

  def update

  end

  def destroy
    if Lift.where(lift_type_id: params[:id]).empty?
      LiftType.destroy(params[:id])
    else
      LiftType.find(id: params[:id]).update(
        name: "Deleted #{LiftType.where('LOWER(name) like ?', 'deleted').size + 1}"
      )
    end
    redirect_to :lift_types, status: :see_other, notice: "Lift type successfully deleted."
  end

  private

  def lift_type_params
    params.require(:lift_type).permit(
    :id,
    :name
    )
  end

  def set_lift_type
    @lift_type = LiftType.find(params[:id])
  end
end
