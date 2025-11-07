Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    # React uygulamasının çalıştığı adresi buraya ekle. 
    # Varsayılan Vite adresi genellikle 5173'tür.
    origins 'http://localhost:5173', 'http://127.0.0.1:5173' 

    resource '*',
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head]
  end
end