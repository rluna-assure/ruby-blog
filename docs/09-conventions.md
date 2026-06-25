# 09 — Convenciones y flujo de trabajo

## Estilo de código

- Se sigue **rubocop-rails-omakase**, el estilo "omakase" oficial de Rails.
- Ejecutar antes de cada commit:

```bash
bin/rubocop -a   # Autocorrige lo posible
```

## Convenciones de Rails

- **Modelos** en singular y CamelCase (`Post`, `Comment`).
- **Tablas** en plural y snake_case (`posts`, `comments`).
- **Controladores** en plural (`PostsController`).
- Lógica de negocio en modelos; controladores delgados.
- Vistas con parciales reutilizables (`_post.html.erb`).
- Usar Turbo Frames/Streams antes que JavaScript a medida.

## Rendimiento (consultas)

- **Evitar consultas N+1.** Cuando una vista muestra datos de una relación por
  cada fila, precargar la asociación con `includes`. Por ejemplo, en la tabla de
  artículos del administrador (que muestra el nombre del autor de cada artículo),
  usar `Post.includes(:user)` en lugar de acceder a `post.user` fila por fila.
- Aplicar el mismo criterio en cualquier listado que muestre categorías, etiquetas
  o autores asociados.
- Combinar `includes` con la paginación (Pagy) para cargar solo la página actual.

## Flujo de trabajo Git

- Rama principal: `main`.
- Rama de trabajo actual: `master` (alinear con `main` según el repositorio).
- Crear una rama por funcionalidad: `feature/comentarios`, `fix/slug-unico`.
- Commits pequeños y descriptivos, en imperativo:
  - `Añade modelo Post con validaciones`
  - `Corrige paginación en la portada`
- Abrir Pull Request hacia `main`; pasar pruebas y linters antes de fusionar.

## Mensajes de commit

```
<tipo>: <resumen breve>

<cuerpo opcional explicando el porqué>
```

Tipos sugeridos: `feat`, `fix`, `docs`, `test`, `refactor`, `chore`.

## Seguridad

Las prácticas y medidas de seguridad se documentan de forma consolidada en
[12-security.md](12-security.md) (autenticación, autorización, gestión de
secretos, auditoría con Brakeman/bundler-audit, etc.).

## Documentación

- Mantener esta carpeta `docs/` actualizada al añadir funcionalidades.
- Documentar decisiones de arquitectura relevantes en
  [02-architecture.md](02-architecture.md).
