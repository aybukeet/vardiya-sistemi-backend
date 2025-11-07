Given('sistemde hiç çalışan yok') do
  Employee.delete_all
end

When('yönetici çalışan listesini görüntüler') do
  get '/employees'
  @response_body = JSON.parse(last_response.body)
end

Then('çalışan listesinde {int} kişi görünmelidir') do |count|
  expect(@response_body.length).to eq(count)
end
