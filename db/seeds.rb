# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

User.create!(
  email: 'example@example.com',
  password: 'password',
)
%w(deadlift bench fly squat).each do |name|
  LiftType.create!(name: name)
end
%w(chest legs).each do |name|
  WorkoutType.create!(name: name)
end

WorkoutType.all.each do |workout_type|
  4.times do
    Workout.create!(workout_type: workout_type)
  end
end

Workout.all.each do |workout|
  LiftType.all.each do |lift_type|
    Lift.create(
      workout: workout,
      lift_type: lift_type,
    )
  end
end

Lift.all.each do |lift|
  3.times do
    lift.lift_sets.create(
      reps: rand(6..10),
      weight: rand(25..250),
    )
  end
end
