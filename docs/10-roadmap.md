# 10 — Hoja de ruta

## v1 — MVP (objetivo inicial)

- [x] Definición de arquitectura y modelo de datos (documentación).
- [ ] Autenticación de autores/administradores.
- [ ] Gestión de usuarios: alta/baja por el administrador.
- [ ] CRUD de artículos con estados borrador/publicado.
- [ ] CRUD de categorías.
- [ ] CRUD de etiquetas.
- [ ] Vista pública: portada, detalle, listados.
- [ ] Comentarios con moderación.
- [ ] Búsqueda básica.
- [ ] Imagen de portada (Active Storage).
- [ ] PostgreSQL en desarrollo (Docker Compose) y producción.
- [ ] Despliegue con Kamal.

## v2 — Mejoras

- [ ] Feed **RSS/Atom** y **sitemap.xml**.
- [ ] Editor de texto enriquecido (Action Text / Trix).
- [ ] Borradores con autoguardado.
- [ ] Artículos relacionados.
- [ ] Likes / reacciones.
- [ ] Notificaciones por email (autor recibe aviso de comentarios).
- [ ] SEO: metaetiquetas Open Graph y datos estructurados.

## v3 — Escalabilidad y comunidad

- [ ] Búsqueda full-text avanzada con PostgreSQL (tsvector / pg_trgm).
- [ ] Almacenamiento de imágenes en S3.
- [ ] Roles y permisos más finos (editores, colaboradores).
- [ ] Programación de publicaciones (publicar en fecha futura).
- [ ] Estadísticas de lectura (vistas por artículo).
- [ ] Internacionalización (i18n) multi-idioma.
- [ ] API JSON pública para integraciones.

## Ideas a evaluar

- Modo oscuro / temas.
- Newsletter integrada.
- Comentarios anidados (respuestas a comentarios).
- Búsqueda full-text avanzada.

> Las prioridades pueden cambiar según las necesidades. Consultar
> [05-features.md](05-features.md) para el detalle de funcionalidades de v1.
