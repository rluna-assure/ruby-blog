# 03 — Instalación y entorno de desarrollo

## Requisitos previos

| Herramienta | Versión | Notas |
|-------------|---------|-------|
| Ruby | 4.0.5 | Recomendado usar un gestor (rbenv, asdf, RubyInstaller en Windows). |
| Bundler | Reciente | `gem install bundler` |
| PostgreSQL | 17 | Se levanta con Docker (ver abajo) o instalación local. |
| Docker + Docker Compose | Reciente | Para la base de datos en desarrollo. |
| Git | Reciente | Control de versiones. |

> La aplicación usa la gema **`pg`** para conectarse a PostgreSQL. Asegúrate de que
> el `Gemfile` la incluya (reemplazando a `sqlite3`).

## Instalación paso a paso

```bash
# 1. Clonar el repositorio
git clone <URL-del-repo>
cd blog

# 2. Instalar dependencias
bundle install

# 3. Levantar PostgreSQL con Docker Compose
docker compose up -d db

# 4. Preparar la base de datos (crea, migra y carga seeds)
bin/rails db:prepare

# 5. Arrancar el servidor de desarrollo
bin/dev          # o: bin/rails server
```

La aplicación quedará disponible en `http://localhost:3000`.

## Variables de entorno (`.env`)

La configuración se gestiona con un archivo **`.env`** en la raíz, cargado por la
gema **`dotenv-rails`** en desarrollo y pruebas. Pasos:

```bash
cp .env.example .env   # Copiar la plantilla
# Editar .env con tus valores
```

> El archivo `.env` **no se versiona** (está en `.gitignore`); solo se versiona la
> plantilla `.env.example`. En una fase posterior se migrarán los secretos a las
> **credenciales cifradas** de Rails (`bin/rails credentials:edit` +
> `RAILS_MASTER_KEY`); ver [12-security.md](../docs/12-security.md).

| Variable | Uso |
|----------|-----|
| `RAILS_ENV` | Entorno (`development`, `test`, `production`). |
| `POSTGRES_USER` / `POSTGRES_PASSWORD` / `POSTGRES_DB` / `POSTGRES_PORT` | Credenciales del contenedor PostgreSQL (docker-compose). |
| `DATABASE_URL` | Cadena de conexión de la app a PostgreSQL. |
| `RAILS_MASTER_KEY` | Clave de credenciales cifradas (fase posterior). |

## Base de datos con Docker Compose

El archivo `docker-compose.yml` de la raíz define un servicio **PostgreSQL 17**
para desarrollo. Variables configurables (con valores por defecto):

| Variable | Por defecto | Uso |
|----------|-------------|-----|
| `POSTGRES_USER` | `blog` | Usuario de la base de datos. |
| `POSTGRES_PASSWORD` | `blog_password` | Contraseña. |
| `POSTGRES_DB` | `blog_development` | Base de datos inicial. |
| `POSTGRES_PORT` | `5432` | Puerto expuesto en el host. |

```bash
docker compose up -d db     # Levantar PostgreSQL
docker compose ps           # Ver estado
docker compose logs -f db   # Ver logs
docker compose down         # Detener (los datos persisten en el volumen)
```

Los datos se guardan en el volumen `postgres_data`, por lo que sobreviven a
reinicios del contenedor. La configuración de conexión va en
`config/database.yml` (host `localhost`, usuario y contraseña anteriores).

## Comandos útiles

```bash
bin/rails console          # Consola interactiva
bin/rails db:migrate       # Aplicar migraciones
bin/rails db:seed          # Cargar datos de ejemplo
bin/rails test             # Ejecutar pruebas
bin/rubocop                # Análisis de estilo
bin/brakeman               # Análisis de seguridad
bundle exec bundler-audit  # Auditoría de dependencias
```

## Notas para Windows

- El `Gemfile` ya incluye `tzinfo-data` para Windows.
- Se recomienda usar **RubyInstaller con DevKit** o **WSL2** para una experiencia
  más cercana a producción.
