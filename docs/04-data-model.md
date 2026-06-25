# 04 — Modelo de datos

## Diagrama entidad-relación

```
┌─────────────┐        ┌──────────────┐        ┌─────────────┐
│    User     │        │     Post     │        │  Category   │
│─────────────│        │──────────────│        │─────────────│
│ id          │ 1    * │ id           │ *    1 │ id          │
│ name        │────────│ user_id (FK) │────────│ name        │
│ email       │        │ category_id  │        │ slug        │
│ password_*  │        │ title        │        └─────────────┘
│ role        │        │ slug         │
└─────────────┘        │ body         │        ┌─────────────┐
       │               │ status       │        │     Tag     │
       │               │ published_at │        │─────────────│
       │ 1             │ created_at   │ *    * │ id          │
       │               │ updated_at   │────────│ name        │
       │ *             └──────────────┘  (via  │ slug        │
┌─────────────┐               │ 1     Tagging) └─────────────┘
│   Comment   │               │
│─────────────│               │ *
│ id          │ *           1 │
│ post_id (FK)│───────────────┘
│ user_id (FK)│
│ author_name │
│ body        │
│ approved    │
│ created_at  │
└─────────────┘
```

## Entidades

### User (Usuario)

Autores y administradores del blog.

| Campo | Tipo | Notas |
|-------|------|-------|
| `id` | integer | Clave primaria. |
| `name` | string | Nombre visible. |
| `email` | string | Único; usado para login. |
| `password_digest` | string | Hash de contraseña (`has_secure_password`). |
| `role` | string/integer (enum) | Uno de: `user`, `author`, `admin`. |
| `active` | boolean | Si el usuario está dado de alta (`true`) o de baja (`false`). |
| `created_at` / `updated_at` | datetime | Timestamps. |

**Relaciones:** `has_many :posts`, `has_many :comments`.

> Requiere descomentar la gema `bcrypt` en el `Gemfile` para `has_secure_password`.

**Roles (`role`):**
- **`user`** — lector registrado. Puede iniciar sesión y comentar como usuario
  autenticado; no crea artículos ni accede al panel.
- **`author`** — además de lo anterior, crea y gestiona **sus propios** artículos
  en el panel de administración.
- **`admin`** — control total: gestiona todos los artículos, categorías,
  etiquetas, comentarios y el alta/baja de usuarios.

**Gestión por el administrador:** el administrador puede **dar de alta** (crear)
y **dar de baja** usuarios. La baja se modela mediante el campo `active`
(desactivación lógica), de modo que se preserva la autoría de los artículos y
comentarios existentes. Un usuario inactivo no puede iniciar sesión.

### Post (Artículo)

Unidad de contenido principal.

| Campo | Tipo | Notas |
|-------|------|-------|
| `id` | integer | Clave primaria. |
| `user_id` | integer (FK) | Autor. |
| `category_id` | integer (FK, nullable) | Categoría. |
| `title` | string | Título. |
| `slug` | string | Identificador legible para la URL (único). |
| `body` | text | Contenido (texto enriquecido). |
| `status` | string/integer | `draft` o `published`. |
| `published_at` | datetime | Fecha de publicación. |
| `created_at` / `updated_at` | datetime | Timestamps. |

**Relaciones:** `belongs_to :user`, `belongs_to :category` (opcional),
`has_many :comments`, `has_many :tags, through: :taggings`,
`has_one_attached :cover_image` (Active Storage).

**Atributos derivados (no se almacenan):**
- **Resumen / extracto:** las **primeras 20 letras** de `body`, con "…" si el
  contenido es más largo. Se calcula al vuelo (p. ej. con `body.truncate(20)`).
- **Tiempo desde la publicación:** texto relativo a partir de `published_at`
  (p. ej. "hace 3 días"), usando el helper `time_ago_in_words` de Rails.

### Category (Categoría)

Agrupación temática. Un artículo pertenece a una sola categoría.

| Campo | Tipo | Notas |
|-------|------|-------|
| `id` | integer | Clave primaria. |
| `name` | string | Nombre único. |
| `slug` | string | Para la URL. |

**Relaciones:** `has_many :posts`.

### Tag (Etiqueta)

Palabra clave. Relación muchos-a-muchos con artículos.

| Campo | Tipo | Notas |
|-------|------|-------|
| `id` | integer | Clave primaria. |
| `name` | string | Nombre único. |
| `slug` | string | Para la URL. |

**Relaciones:** `has_many :posts, through: :taggings`.

### Tagging (Tabla de unión)

Relaciona `Post` y `Tag`.

| Campo | Tipo | Notas |
|-------|------|-------|
| `post_id` | integer (FK) | |
| `tag_id` | integer (FK) | |

### Comment (Comentario)

Respuesta de un lector a un artículo.

| Campo | Tipo | Notas |
|-------|------|-------|
| `id` | integer | Clave primaria. |
| `post_id` | integer (FK) | Artículo comentado. |
| `user_id` | integer (FK, nullable) | Si el comentarista está autenticado. |
| `author_name` | string | Nombre si es visitante anónimo. |
| `body` | text | Texto del comentario. |
| `approved` | boolean | Moderación (por defecto `false`). |
| `created_at` | datetime | Timestamp. |

**Relaciones:** `belongs_to :post`, `belongs_to :user` (opcional).

## Índices recomendados

- `users.email` → único.
- `users.active` → para filtrar usuarios activos.
- `posts.slug` → único.
- `posts.user_id`, `posts.category_id` → índices de FK.
- `posts.status`, `posts.published_at` → para listados públicos.
- `categories.slug`, `tags.slug` → únicos.
- `taggings.post_id + tag_id` → índice compuesto único.
- `comments.post_id`, `comments.approved` → para listar comentarios aprobados.

## Reglas de validación (resumen)

- **User:** `email` presente, único y con formato válido; `name` presente;
  `active` por defecto `true`.
- **Post:** `title` presente; `slug` presente y único; `body` presente al publicar.
- **Category / Tag:** `name` presente y único.
- **Comment:** `body` presente; `author_name` presente si no hay usuario.
