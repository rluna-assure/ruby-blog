# 06 — Rutas y controladores

Propuesta de rutas RESTful para el blog. Se separan las rutas **públicas** de las
de **administración** mediante un namespace.

## Rutas públicas

| Verbo | Ruta | Controlador#Acción | Descripción |
|-------|------|--------------------|-------------|
| GET | `/` | `posts#index` | Timeline de artículos publicados (scroll infinito). Admite filtros `?category=<slug>`, `?tag=<slug>` y/o `?author=<id>`. |
| GET | `/posts/:slug` | `posts#show` | Detalle de un artículo. |
| GET | `/categories/:slug` | `categories#show` | Artículos de una categoría (atajo a `/?category=<slug>`). |
| GET | `/tags/:slug` | `tags#show` | Artículos de una etiqueta (atajo a `/?tag=<slug>`). |
| GET | `/search` | `searches#show` | Resultados de búsqueda. |
| POST | `/posts/:slug/comments` | `comments#create` | Crear comentario. |

## Autenticación

| Verbo | Ruta | Controlador#Acción | Descripción |
|-------|------|--------------------|-------------|
| GET | `/login` | `sessions#new` | Formulario de login. |
| POST | `/login` | `sessions#create` | Iniciar sesión. |
| DELETE | `/logout` | `sessions#destroy` | Cerrar sesión. |

## Rutas de administración (`namespace :admin`)

Requieren usuario autenticado.

> Las vistas de índice de **artículos**, **categorías**, **etiquetas** y
> **usuarios** usan **paginación clásica** (parámetro `?page=<n>` con controles de
> páginas), a diferencia del timeline público, que usa scroll infinito. En
> `/admin/posts` el autor ve solo sus propios artículos paginados; el administrador
> ve los de todos.

| Verbo | Ruta | Controlador#Acción | Descripción |
|-------|------|--------------------|-------------|
| GET | `/admin` | `admin/dashboard#show` | Panel principal. |
| GET | `/admin/posts` | `admin/posts#index` | Lista de artículos. |
| GET | `/admin/posts/new` | `admin/posts#new` | Nuevo artículo. |
| POST | `/admin/posts` | `admin/posts#create` | Crear artículo. |
| GET | `/admin/posts/:id/edit` | `admin/posts#edit` | Editar artículo. |
| PATCH | `/admin/posts/:id` | `admin/posts#update` | Actualizar artículo. |
| DELETE | `/admin/posts/:id` | `admin/posts#destroy` | Eliminar artículo. |
| `resources` | `/admin/categories` | `admin/categories` | CRUD de categorías. |
| `resources` | `/admin/tags` | `admin/tags` | CRUD completo de etiquetas (index/new/create/edit/update/destroy). |
| GET | `/admin/comments` | `admin/comments#index` | Moderación de comentarios. |
| PATCH | `/admin/comments/:id/approve` | `admin/comments#approve` | Aprobar comentario. |
| DELETE | `/admin/comments/:id` | `admin/comments#destroy` | Eliminar comentario. |
| GET | `/admin/users` | `admin/users#index` | Lista de usuarios. |
| GET | `/admin/users/new` | `admin/users#new` | Formulario de alta. |
| POST | `/admin/users` | `admin/users#create` | Dar de alta usuario. |
| GET | `/admin/users/:id/edit` | `admin/users#edit` | Editar usuario. |
| PATCH | `/admin/users/:id` | `admin/users#update` | Actualizar usuario. |
| PATCH | `/admin/users/:id/deactivate` | `admin/users#deactivate` | Dar de baja (lógica). |
| PATCH | `/admin/users/:id/activate` | `admin/users#activate` | Reactivar usuario. |

## Ejemplo de `config/routes.rb` (referencia)

```ruby
Rails.application.routes.draw do
  root "posts#index"

  get  "login",  to: "sessions#new"
  post "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resources :posts, only: %i[show], param: :slug do
    resources :comments, only: %i[create]
  end

  resources :categories, only: %i[show], param: :slug
  resources :tags,       only: %i[show], param: :slug
  resource  :search,     only: %i[show]

  namespace :admin do
    root "dashboard#show"
    resources :posts
    resources :categories
    resources :tags
    resources :comments, only: %i[index destroy] do
      member { patch :approve }
    end
    resources :users do
      member do
        patch :activate
        patch :deactivate
      end
    end
  end
end
```

## Filtros del listado de artículos

`posts#index` acepta parámetros de consulta para filtrar:

| Parámetro | Ejemplo | Efecto |
|-----------|---------|--------|
| `category` | `/?category=rails` | Solo artículos de esa categoría. |
| `tag` | `/?tag=hotwire` | Solo artículos con esa etiqueta. |
| `author` | `/?author=12` | Solo artículos de ese autor (por `id` del usuario). |
| combinados | `/?category=rails&tag=hotwire&author=12` | Artículos que cumplen **todos** los filtros a la vez. |
| `page` | `/?category=rails&page=2` | Lote del timeline que Turbo solicita al hacer scroll; compatible con los filtros. |

Las rutas `/categories/:slug` y `/tags/:slug` son atajos legibles equivalentes a
aplicar el filtro correspondiente en el listado.

## Notas

- Los recursos públicos usan `slug` en lugar de `id` para URLs amigables.
- El espacio `admin` se protege con un `before_action` de autenticación en un
  controlador base `Admin::BaseController`.
- Respuestas pensadas para HTML + Turbo; se puede añadir formato JSON con Jbuilder
  donde haga falta.
