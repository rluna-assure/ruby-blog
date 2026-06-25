# Documentación — Blog en Ruby on Rails

Bienvenido a la documentación del proyecto **Blog**, una aplicación web construida
con Ruby on Rails 8 para publicar y gestionar artículos.

Esta carpeta reúne todo lo necesario para entender, instalar, desarrollar,
probar y desplegar el proyecto.

## Índice

| Documento | Descripción |
|-----------|-------------|
| [01-overview.md](01-overview.md) | Visión general, objetivos y alcance del proyecto. |
| [02-architecture.md](02-architecture.md) | Arquitectura, stack tecnológico y decisiones de diseño. |
| [03-setup.md](03-setup.md) | Requisitos e instalación del entorno de desarrollo. |
| [04-data-model.md](04-data-model.md) | Modelo de datos: entidades, atributos y relaciones. |
| [05-features.md](05-features.md) | Funcionalidades del blog (épicas e historias de usuario). |
| [06-routes.md](06-routes.md) | Rutas, controladores y endpoints. |
| [07-testing.md](07-testing.md) | Estrategia y ejecución de pruebas. |
| [08-deployment.md](08-deployment.md) | Despliegue con Docker y Kamal. |
| [09-conventions.md](09-conventions.md) | Convenciones de código, estilo y flujo de trabajo Git. |
| [10-roadmap.md](10-roadmap.md) | Hoja de ruta y futuras mejoras. |
| [11-dependencies.md](11-dependencies.md) | Dependencias del proyecto (gemas) y cambios respecto al Gemfile por defecto. |
| [12-security.md](12-security.md) | Medidas de seguridad: autenticación, autorización, secretos, auditoría y recomendaciones. |
| [13-seeds.md](13-seeds.md) | Datos iniciales (seeds): roles, usuarios por defecto y datos de ejemplo. |

## Resumen rápido

- **Lenguaje:** Ruby 4.0.5
- **Framework:** Ruby on Rails 8.1
- **Base de datos:** PostgreSQL 17 (desarrollo vía Docker Compose, pruebas y producción)
- **Front-end:** Hotwire (Turbo + Stimulus) + Propshaft + Import Maps
- **Despliegue:** Docker + Kamal + Thruster

> Esta documentación describe el proyecto a nivel de diseño. No incluye código de
> implementación; sirve como guía para construir y mantener el blog.
