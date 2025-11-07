class ShiftsController < ApplicationController
  # TÜM VARDİYALARI GETİR
  def index
    shifts = Shift.includes(:employee).all
    render json: shifts.as_json(include: { employee: { only: [:id, :name, :email, :role] } })
  end

  # YENİ VARDİYA EKLE
  def create
    shift = Shift.new(shift_params)

    if shift.save
      render json: shift.as_json(include: { employee: { only: [:id, :name, :email, :role] } }), status: :created
    else
      render json: { errors: shift.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def shift_params
    params.require(:shift).permit(:day, :employee_id, :shift_type)
  end
end
