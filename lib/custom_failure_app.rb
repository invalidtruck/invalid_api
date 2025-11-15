class CustomFailureApp < Devise::FailureApp
  def respond
    if request.format.json?
      json_401_error
    else
      super
    end
  end

  def json_401_error
    self.status = 401
    self.content_type = "application/json"
    self.response_body = {
      error: i18n_message,
      status: 401,
      message: "Acceso no autorizado. Se requiere autenticación."
    }.to_json
  end
end
