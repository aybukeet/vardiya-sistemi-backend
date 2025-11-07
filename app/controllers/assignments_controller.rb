class AssignmentsController < ApplicationController
  def index
    assignments = Assignment.includes(:employee, :shift).all
    render json: assignments.to_json(include: [:employee, :shift])
  end

  def create
    assignment = Assignment.new(assignment_params)
    if assignment.save
      render json: assignment, status: :created
    else
      render json: { errors: assignment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def assignment_params
    params.require(:assignment).permit(:employee_id, :shift_id, :date)
  end
end
