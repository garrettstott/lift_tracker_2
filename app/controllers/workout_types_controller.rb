class WorkoutTypesController < ApplicationController

  before_action :set_workout_type, only: [:show, :edit, :update, :destroy]

  def index
    @workout_types = WorkoutType.all
  end

  def show
  end

  def new
    @workout_types = WorkoutType.new
  end

  def create
    workout_type = WorkoutType.create(workout_type_params)
    if workout_type.persisted?
      redirect_to :workout_types, notice: "Workout type successfully created."
    else
      redirect_to :workout_types, notice: "Workout type not successfully created."
    end

  end

  def edit

  end

  def update

  end

  def destroy
    if Workout.where(workout_type_id: params[:id]).empty?
      WorkoutType.destroy(params[:id])
    else
      WorkoutType.find(id: params[:id]).update(
        name: "Deleted #{WorkoutType.where('LOWER(name) like ?', 'deleted').size + 1}"
      )
    end
    redirect_to :workout_types, status: :see_other, notice: "Workout type successfully deleted."
  end

  private

  def workout_type_params
    params.require(:workout_type).permit(
    :id,
    :name
    )
  end

  def set_workout_type
    @workout_type = WorkoutType.find(params[:id])
  end
end
