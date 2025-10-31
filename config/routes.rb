Rails.application.routes.draw do
  # Definir rutas para las páginas estáticas
  get "static_pages/home"
  get "static_pages/help"
  get "static_pages/about"
  get "static_pages/contact"

  # Define la ruta raíz
  root "static_pages#home"  # Esta es la página de inicio

  # Ruta para verificar el estado de la aplicación
  get "up" => "rails/health#show", as: :rails_health_check

  # Rutas para las páginas estáticas (aquí utilizamos la convención de "get '/nombre'...")
  get '/help', to: 'static_pages#help'
  get '/about', to: 'static_pages#about'
  get '/contact', to: 'static_pages#contact'

  # Las siguientes rutas están comentadas, puedes eliminarlas si no las necesitas
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
