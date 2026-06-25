# 13 — Datos iniciales (seeds)

Define los datos que carga `db/seeds.rb` al ejecutar `bin/rails db:seed` (o
`bin/rails db:prepare`). El objetivo es dejar la aplicación lista para usar con
los **roles** y un **usuario administrador** inicial.

## Roles

El rol vive en el campo `User.role` como **enum** con tres valores:

| Rol | Valor | Descripción |
|-----|-------|-------------|
| Usuario | `user` | Lector registrado: inicia sesión y comenta autenticado. |
| Autor | `author` | Crea y gestiona sus propios artículos. |
| Administrador | `admin` | Control total del sitio y de los usuarios. |

> Los roles se modelan como un **enum de Active Record** (no como una tabla
> aparte), por lo que los "seeds de roles" consisten en crear usuarios con cada
> rol, no registros de una tabla `roles`.

## Usuarios iniciales

Los seeds crean un usuario por cada rol para poder probar la aplicación de
inmediato. Las contraseñas deben tomarse de variables de entorno (`.env`) y
**nunca** quedar escritas en claro en `db/seeds.rb`.

| Usuario | Rol | Email (ejemplo) | Contraseña |
|---------|-----|-----------------|------------|
| Administrador | `admin` | `admin@blog.test` | `ENV["ADMIN_PASSWORD"]` |
| Autor | `author` | `author@blog.test` | `ENV["AUTHOR_PASSWORD"]` |
| Usuario | `user` | `user@blog.test` | `ENV["USER_PASSWORD"]` |

Todos se crean con `active = true`.

## Datos de ejemplo (opcional, solo en desarrollo)

Para tener contenido visible en el timeline desde el primer arranque:

- Algunas **categorías** base (p. ej. "Rails", "Hotwire", "General").
- Algunas **etiquetas** base (p. ej. "tutorial", "noticias").
- Varios **artículos publicados** del autor de ejemplo, para ver el timeline,
  los filtros y la paginación.

> Estos datos de ejemplo deben cargarse **solo** cuando `Rails.env.development?`,
> para no contaminar producción.

## Idempotencia

`db/seeds.rb` debe poder ejecutarse varias veces sin duplicar datos. Se recomienda
usar `find_or_create_by!` (buscando por `email`, `name` o `slug`) en lugar de
`create!`.

## Variables de entorno relacionadas

Añadir a `.env` / `.env.example` las contraseñas de los usuarios sembrados:

```
ADMIN_PASSWORD=
AUTHOR_PASSWORD=
USER_PASSWORD=
```

## Ejecución

```bash
bin/rails db:seed       # Cargar seeds
bin/rails db:prepare    # Crear + migrar + sembrar (si la BD no existe)
```
