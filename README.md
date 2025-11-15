# InvalidApi

Proyecto API REST simple (Rails 8) para gestionar `Post` con autenticación por `Devise` + JWT y serialización JSON:API.

Contenido del repositorio
- `app/controllers` : controladores (ej. `PostsController`, autenticación `users/*`)
- `app/models` : modelos (`User`, `Post`, `JwtDenylist`)
- `app/serializers` : serializadores JSON:API (`PostSerializer`, `UserSerializer`)
- `config/routes.rb` : rutas (Devise y recursos `posts`)
- `Gemfile` : dependencias principales (Rails, `jsonapi-serializer`, `devise`, `devise-jwt`...)

Descripción rápida
Esta aplicación expone endpoints para crear/leer/actualizar/eliminar posts. Las rutas de autenticación están provistas por `devise` y se usa JWT para la autenticación en la API.

Requisitos
- Ruby 3.4.x (ej. 3.4.7)
- Rails ~> 8.1
- SQLite3 (por defecto en `development`/`test`)
- Bundler

Instalación (local)
1. Clona el repositorio y entra en la carpeta del proyecto:

```
git clone <repo-url>
cd invalid_api
```

2. Instala gemas:

```
bundle install
```

3. Crea y migra la base de datos:

```
bin/rails db:create db:migrate
```

4. (Opcional) Cargar datos de ejemplo:

```
bin/rails db:seed
```

Ejecutar la aplicación

```
bin/rails server -b 127.0.0.1 -p 3000
```

La API quedará disponible en `http://127.0.0.1:3000`.

Endpoints principales
- Registro: `POST /signup` (según configuración de Devise, parámetros `user[email]`, `user[password]`, `user[password_confirmation]`)
- Login: `POST /login` (Devise - devuelve JWT en respuesta / cabeceras según `devise-jwt`)
- Posts CRUD:
	- `GET /posts` — lista posts del usuario autenticado
	- `GET /posts/:id` — muestra un post (solo del usuario)
	- `POST /posts` — crea un post (parámetros: `post[title]`, `post[content]`)
	- `PUT /posts/:id` — actualiza un post
	- `DELETE /posts/:id` — elimina un post

Autenticación
- Se usa `devise` + `devise-jwt`. Asegúrate de enviar el token JWT en el encabezado `Authorization: Bearer <token>` en las peticiones que requieran autenticación.

Serialización
- Se usa `jsonapi-serializer` para producir respuestas con formato JSON:API.
- Los serializadores están en `app/serializers`:
	- `PostSerializer` expone atributos `id, title, content, created_at, updated_at, user_id` y un `link :self` que actualmente devuelve solo la ruta (`only_path: true`). Si prefieres URLs absolutas, configura `default_url_options[:host]` en `config/environments/development.rb`.

Errores comunes y notas
- `ArgumentError (wrong number of arguments)` al llamar a `serializable_hash(...)`: esta aplicación usa una versión del serializador que no acepta pasar opciones directamente a `serializable_hash`. El código del controlador pasa `PostSerializer.new(obj).serializable_hash` sin argumentos para evitar ese error.
- Si necesitas que los enlaces (`post_url`) incluyan host, añade por ejemplo en `config/environments/development.rb`:

```ruby
Rails.application.routes.default_url_options[:host] = 'localhost:3000'
```

Depuración
- Para depurar localmente puedes usar la gema `debug` (ya está en `Gemfile` en `:development, :test`) y la extensión Ruby LSP o el adaptador `rdebug-ide`/`debase` si prefieres attachear un IDE.
- Ejemplos:

```
bin/rails server
# o (con rdebug-ide):
# bundle exec rdebug-ide --host 127.0.0.1 --port 1234 -- bin/rails server
```

Ejecutar tests
- Este proyecto incluye tests en `test/` (Minitest). Ejecuta:

```
bin/rails test
```

Contribuciones y despliegue
- Este README cubre la ejecución local. Para despliegue en producción, configura variables de entorno, una base de datos externa (Postgres), y revisa las gemas marcadas `require: false` en `Gemfile`.

Contacto
- Si necesitas ayuda adicional con la configuración del debugger, los serializadores o la autenticación JWT, describe el problema y te ayudo a reproducir y corregirlo.



