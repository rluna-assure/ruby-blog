# 02 — Arquitectura

## Stack tecnológico

| Capa | Tecnología | Notas |
|------|-----------|-------|
| Lenguaje | Ruby 4.0.5 | Definido en `.ruby-version`. |
| Framework | Rails 8.1 | Patrón MVC. |
| Base de datos | PostgreSQL 17 | Usada en desarrollo, pruebas y producción (vía gema `pg`). |
| Servidor web | Puma + Thruster | Thruster añade caché/compresión HTTP y X-Sendfile. |
| Assets | Propshaft | Pipeline moderno y ligero de assets. |
| JavaScript | Import Maps | Sin bundler; ESM nativo en el navegador. |
| Front-end interactivo | Hotwire (Turbo + Stimulus) | Navegación tipo SPA sin JS pesado. |
| Plantillas JSON | Jbuilder | Para respuestas JSON cuando se necesiten. |
| Caché | Solid Cache | Caché respaldada por base de datos. |
| Trabajos en segundo plano | Solid Queue | Cola de Active Job respaldada por base de datos. |
| WebSockets | Solid Cable | Action Cable respaldado por base de datos. |
| Procesado de imágenes | image_processing | Variantes de Active Storage. |
| Despliegue | Docker + Kamal | Contenedor desplegable en cualquier servidor. |

> Se usa **PostgreSQL** como base de datos relacional principal. **Solid Queue /
> Cache / Cable** se ejecutan respaldados por la propia base de datos, evitando la
> necesidad de Redis. En desarrollo, PostgreSQL se levanta con `docker-compose`
> (ver [03-setup.md](03-setup.md) y el archivo `docker-compose.yml` de la raíz).

## Patrón MVC

```
Navegador
   │  HTTP
   ▼
Rutas (config/routes.rb)
   │
   ▼
Controladores (app/controllers)
   │            │
   ▼            ▼
Modelos      Vistas (app/views, Turbo/Stimulus)
(app/models)
   │
   ▼
Base de datos (SQLite vía Active Record)
```

- **Modelos:** lógica de negocio y persistencia con Active Record.
- **Vistas:** plantillas ERB potenciadas con Turbo Frames/Streams.
- **Controladores:** orquestan la petición y la respuesta.

## Estructura de carpetas (Rails estándar)

```
blog/
├── app/
│   ├── controllers/   # Controladores
│   ├── models/        # Modelos Active Record
│   ├── views/         # Plantillas ERB
│   ├── helpers/       # Helpers de vista
│   ├── javascript/    # Controladores Stimulus, import maps
│   ├── jobs/          # Trabajos de Active Job (Solid Queue)
│   └── mailers/       # Correos
├── config/            # Configuración, rutas, entornos
├── db/                # Migraciones, schema, seeds
├── lib/               # Código de soporte
├── public/            # Archivos estáticos
├── test/              # Pruebas (Minitest)
├── storage/           # Archivos de Active Storage (local)
├── docker-compose.yml # Servicio de PostgreSQL para desarrollo
└── docs/              # Esta documentación
```

## Componentes en segundo plano

- **Active Job + Solid Queue:** notificaciones por email, procesado de imágenes,
  tareas diferidas. Se ejecuta dentro del mismo proceso o como worker separado.
- **Action Cable + Solid Cable:** actualizaciones en vivo (p. ej. nuevos
  comentarios) mediante Turbo Streams.

## Decisiones de diseño

1. **Monolito Hotwire en lugar de SPA + API.** Menor complejidad, despliegue
   único, buena experiencia de usuario.
2. **PostgreSQL como base de datos.** Robusto, escalable y con búsqueda full-text
   nativa para futuras mejoras. En desarrollo corre en un contenedor Docker.
3. **Sin Redis.** Caché, colas y cable van sobre la base de datos (Solid *).
4. **Active Storage local** para imágenes en v1; migrable a S3 después.
