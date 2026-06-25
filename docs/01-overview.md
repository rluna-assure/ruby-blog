# 01 — Visión general

## ¿Qué es?

**Blog** es una aplicación web que permite crear, publicar y administrar
artículos (posts), organizarlos por categorías y etiquetas, y permitir que los
lectores interactúen mediante comentarios.

El objetivo es ofrecer una plataforma de publicación sencilla, rápida y
mantenible, construida sobre el stack por defecto de Ruby on Rails 8.

## Objetivos

- Publicar artículos con texto enriquecido e imágenes.
- Organizar contenido por **categorías** y **etiquetas**.
- Permitir **comentarios** de los lectores.
- Ofrecer un **panel de administración** para autores.
- Página principal en formato **timeline** (feed cronológico con scroll infinito).
- Búsqueda y filtrado de artículos por categoría, etiqueta y autor.
- Buen rendimiento y experiencia tipo SPA mediante Hotwire, sin construir una API
  separada ni un front-end JavaScript pesado.

## Alcance

### Dentro del alcance (v1)

- Gestión de artículos (CRUD): crear, leer, actualizar, eliminar.
- Estados de publicación: borrador / publicado.
- Categorías y etiquetas.
- Comentarios de lectores (con moderación básica).
- Autenticación de autores/administradores.
- Vista pública del blog (portada, detalle de artículo, listados por categoría/etiqueta).

### Fuera del alcance (v1)

- Multi-tenancy (varios blogs en una instalación).
- Editor colaborativo en tiempo real.
- Sistema de suscripciones de pago.
- Aplicación móvil nativa.

Ver [10-roadmap.md](10-roadmap.md) para mejoras futuras.

## Roles de usuario

| Rol | Descripción | Capacidades principales |
|-----|-------------|--------------------------|
| **Visitante** | No autenticado (sin cuenta) | Leer artículos publicados y comentar (según configuración). |
| **`user`** | Lector registrado | Iniciar sesión y comentar como usuario autenticado. |
| **`author`** | Usuario que publica | Crear y gestionar sus propios artículos. |
| **`admin`** | Privilegios totales | Gestionar todos los artículos, categorías, etiquetas, comentarios y **dar de alta/baja usuarios**. |

> "Visitante" no es un rol almacenado: representa a quien navega sin cuenta. Los
> roles persistidos en `User.role` son **`user`**, **`author`** y **`admin`**.

## Glosario

- **Post / Artículo:** Unidad de contenido principal del blog.
- **Categoría:** Agrupación temática amplia y exclusiva de un artículo.
- **Etiqueta (tag):** Palabra clave; un artículo puede tener varias.
- **Borrador:** Artículo aún no visible públicamente.
- **Comentario:** Respuesta de un lector a un artículo.
