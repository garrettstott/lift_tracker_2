class WorkoutsController < ApplicationController

  before_action :set_workout, only: [
    :show, :edit, :update, :destroy, :add_lift, :add_lift_set, :destroy_lift_set, :destroy_lift
  ]

  def index
    @workouts = Workout.all.order(id: :desc)
  end

  def new
    @workout = Workout.build
  end

  def show
  end

  def edit
  end

  def update
    if @workout.update(workout_params)
        respond_to do |format|
        format.turbo_stream {
          flash.now[:notice] = "Workout updated successfully"
          render turbo_stream: turbo_stream.replace("flash",
            partial: "shared/flash")
        }
      end
      # redirect_to edit_workout_path(@workout)
    else
      render :edit
    end
  end

  def create
    @workout = Workout.create(
      workout_type: WorkoutType.find_or_create_by!(name: workout_params[:workout_type_name])
    )
    redirect_to edit_workout_path(@workout)
  end

  def add_lift
    @workout.update(workout_params)
    @workout.lifts.create.lift_sets.create

    render :edit
  end

  def add_lift_set
    @workout.update(workout_params)
    lift = @workout.lifts.find(params[:lift_id])
    weight = lift.lift_sets.last.try(:weight)
    lift.lift_sets.create(weight: weight)
    render :edit
  end

  def destroy_lift
    @workout.lifts.find(params[:lift_id]).destroy
    @workout.reload
    render :edit
  end
  def destroy_lift_set
    LiftSet.find(params[:lift_set_id]).destroy
    @workout.reload
    render :edit
  end

  def destroy
    if @workout.destroy
      redirect_to workouts_path
    else
      # TODO
    end
  end

  private

  def set_workout
    @workout = Workout.find(params[:id])
  end

  def workout_params
    params.require(:workout).permit(
      :workout_type_id,
      :workout_type_name,
      lifts_attributes: [
        :id,
        :lift_type_id,
        :_destroy,
        lift_sets_attributes: [
          :id,
          :reps,
          :weight
        ]
      ]
    )
  end
end
