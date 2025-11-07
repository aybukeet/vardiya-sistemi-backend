class ApplicationController < ActionController::API
  # Genel hata yakalama, kimlik kontrolü veya helper metotları buraya eklenebilir.

  def hello
    render json: { message: "Vardiya sistemi API aktif 🎯" }
  end
end
