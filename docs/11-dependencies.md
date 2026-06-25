# 11 — Dependencias (gemas)

Listado de las gemas que utiliza el proyecto, agrupadas por propósito. Se indica
cuáles ya vienen en el `Gemfile` por defecto de Rails 8 y cuáles se **añaden** o
**cambian** según las decisiones de diseño de este blog (PostgreSQL,
autenticación y paginación).

## Núcleo de la aplicación

| Gema | Propósito | Estado |
|------|-----------|--------|
| `rails` (~> 8.1.3) | Framework principal MVC. | Por defecto |
| `pg` | Adaptador de **PostgreSQL** para Active Record. | **Añadir** |
| `puma` (>= 5.0) | Servidor web de aplicaciones. | Por defecto |
| `propshaft` | Pipeline de assets moderno. | Por defecto |
| `bootsnap` | Acelera el arranque mediante caché. | Por defecto |

> ⚠️ La gema `sqlite3` que trae el `Gemfile` por defecto se **elimina**, ya que la
> base de datos pasa a ser PostgreSQL en desarrollo, pruebas y producción.

## Front-end (Hotwire y assets)

| Gema | Propósito | Estado |
|------|-----------|--------|
| `importmap-rails` | JavaScript con import maps (ESM sin bundler). | Por defecto |
| `turbo-rails` | Hotwire Turbo: navegación SPA, Frames y Streams (timeline, scroll infinito, comentarios en vivo). | Por defecto |
| `stimulus-rails` | Hotwire Stimulus: comportamiento JS modesto. | Por defecto |
| `jbuilder` | Plantillas para respuestas JSON. | Por defecto |

## Autenticación y autorización

| Gema | Propósito | Estado |
|------|-----------|--------|
| `bcrypt` (~> 3.1.7) | Hash de contraseñas para `has_secure_password` (login de autores/admin). | **Añadir** (descomentar) |

### Configuración

| Gema | Propósito | Estado |
|------|-----------|--------|
| `dotenv-rails` | Carga variables de entorno desde un archivo `.env` en desarrollo y pruebas. | **Añadir** |

> **Enfoque de configuración (fase actual):** el proyecto usa un archivo **`.env`**
> (gestionado con `dotenv-rails`) para la configuración local. Hay una plantilla
> versionada en `.env.example`; el `.env` real **no se versiona**. En una fase
> posterior se migrará a las **credenciales cifradas** de Rails para los secretos
> (ver [12-security.md](12-security.md)).

> La autenticación se implementa con `has_secure_password` de Active Model (no se
> usa Devise en v1). La autorización por rol (`author`/`admin`) se resuelve con
> lógica propia en los controladores `Admin::`.

## Paginación

| Gema | Propósito | Estado |
|------|-----------|--------|
| `pagy` | **Paginación** de las vistas de administración (categorías, etiquetas, usuarios) y de los lotes del timeline público. | **Añadir** |

> Se elige **Pagy** por ser muy ligera y rápida frente a alternativas como
> Kaminari o will_paginate. Cubre tanto la paginación clásica (con controles de
> páginas) del panel de administración como la carga por lotes del timeline.

## Imágenes y almacenamiento

| Gema | Propósito | Estado |
|------|-----------|--------|
| `image_processing` (~> 1.2) | Variantes de imágenes con Active Storage (portadas de artículos). | Por defecto |

## Infraestructura sobre base de datos (sin Redis)

| Gema | Propósito | Estado |
|------|-----------|--------|
| `solid_queue` | Cola de Active Job respaldada por la base de datos. | Por defecto |
| `solid_cache` | Caché respaldada por la base de datos. | Por defecto |
| `solid_cable` | Action Cable respaldado por la base de datos. | Por defecto |

## Despliegue

| Gema | Propósito | Estado |
|------|-----------|--------|
| `kamal` | Despliegue en contenedores Docker. | Por defecto |
| `thruster` | Aceleración HTTP (caché, compresión, X-Sendfile) delante de Puma. | Por defecto |

## Desarrollo y pruebas

| Gema | Grupo | Propósito | Estado |
|------|-------|-----------|--------|
| `debug` | development, test | Depuración. | Por defecto |
| `web-console` | development | Consola en páginas de error. | Por defecto |
| `brakeman` | development, test | Análisis estático de seguridad. | Por defecto |
| `bundler-audit` | development, test | Auditoría de CVE en dependencias. | Por defecto |
| `rubocop-rails-omakase` | development, test | Estilo de código "omakase". | Por defecto |
| `capybara` | test | Pruebas de sistema (navegador). | Por defecto |
| `selenium-webdriver` | test | Driver de navegador para Capybara. | Por defecto |

## Soporte de plataforma

| Gema | Propósito | Estado |
|------|-----------|--------|
| `tzinfo-data` | Datos de zonas horarias en Windows/JRuby. | Por defecto |

## Resumen de cambios respecto al `Gemfile` por defecto

| Acción | Gema | Motivo |
|--------|------|--------|
| ➖ Quitar | `sqlite3` | Se usa PostgreSQL. |
| ➕ Añadir | `pg` | Adaptador de PostgreSQL. |
| ➕ Añadir | `bcrypt` | Login con `has_secure_password`. |
| ➕ Añadir | `pagy` | Paginación del panel de administración y del timeline. |
| ➕ Añadir | `dotenv-rails` | Carga de configuración desde `.env`. |

> El resto de gemas listadas como "Por defecto" ya vienen incluidas en el
> `Gemfile` generado por Rails 8 y no requieren cambios.
