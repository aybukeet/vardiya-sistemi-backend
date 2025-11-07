class EmployeesController < ApplicationController
  def index
    employees = Employee.all
    render json: employees
  end


  def create
    employee = Employee.new(employee_params)
    if employee.save
      render json: employee, status: :created
    else
      render json: { errors: employee.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # =========================================================
  # ⭐️ EKSİK OLAN KISIM: DESTROY METODU (ÇALIŞAN SİLME)
  # =========================================================
  def destroy
    # Belirtilen ID'ye sahip çalışanı bulur.
    employee = Employee.find_by(id: params[:id])
    
    if employee
      # Çalışanı veritabanından siler.
      employee.destroy
      # Frontend'e başarılı yanıt (204 No Content) döndürülür.
      head :no_content 
      # Rails sunucunuzda, çalışanın silinmesiyle ilişkili 
      # vardiyaların da otomatik silindiğinden emin olunmalıdır (Model ilişkisi).
    else
      # Çalışan bulunamazsa 404 hatası döndürülür.
      render json: { error: "Silinecek çalışan bulunamadı" }, status: :not_found
    end
  end
  # =========================================================


  private

  def employee_params
    # ... (mevcut employee_params metodunuz buraya gelir)
    if params[:employee].present?
      params.require(:employee).permit(:name, :role, :email)
    else
      json = JSON.parse(request.body.read) rescue {}
      ActionController::Parameters.new(json["employee"] || json).permit(:name, :role, :email)
    end
  end
end