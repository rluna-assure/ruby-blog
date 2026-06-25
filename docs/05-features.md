# 05 — Funcionalidades

Las funcionalidades se describen como **épicas** con sus **historias de usuario**
y criterios de aceptación.

## Épica 1 — Gestión de artículos

### HU-1.1 Crear artículo
> Como **autor**, quiero crear un artículo para publicar contenido.

**Criterios de aceptación:**
- Puedo introducir título, cuerpo, categoría y etiquetas.
- Puedo guardarlo como **borrador** o **publicarlo**.
- El `slug` se genera automáticamente a partir del título.
- Puedo adjuntar una imagen de portada.

### HU-1.2 Editar artículo
> Como **autor**, quiero editar mis artículos para corregirlos o actualizarlos.

**Criterios de aceptación:**
- Solo puedo editar mis propios artículos (el admin puede editar todos).
- Los cambios se reflejan al guardar.

### HU-1.3 Eliminar artículo
> Como **autor**, quiero eliminar un artículo que ya no quiero mostrar.

**Criterios de aceptación:**
- Se pide confirmación antes de eliminar.
- Se eliminan en cascada los comentarios asociados.

### HU-1.4 Listar mis artículos
> Como **autor**, quiero ver la lista de mis propios artículos en el panel para
> gestionarlos.

**Criterios de aceptación:**
- En `/admin/posts` el autor ve **solo sus propios** artículos.
- El **administrador** ve **todos los artículos de todos los usuarios** en una
  **tabla paginada**.
- En la vista del administrador, cada fila muestra el **nombre del usuario** que
  creó el artículo (`post.user.name`); en la del autor esta columna es opcional.
- Se muestran tanto **borradores** como **publicados**, con su estado, categoría
  y fecha.
- La lista está **paginada** (paginación clásica con controles de páginas).
- Ordenados por fecha descendente (lo más reciente arriba).
- Cada fila ofrece acciones de **editar** y **eliminar**.

### HU-1.5 Estados de publicación
> Como **autor**, quiero controlar si un artículo es borrador o público.

**Criterios de aceptación:**
- Los borradores no aparecen en la vista pública.
- Al publicar se registra `published_at`.

## Épica 2 — Navegación pública

### HU-2.1 Portada (timeline)
> Como **visitante**, quiero ver un **timeline** con los últimos artículos
> publicados, al estilo de un feed cronológico.

**Criterios de aceptación:**
- Se muestra un **timeline vertical** de artículos publicados, ordenados por fecha
  de publicación **descendente** (lo más reciente arriba).
- La carga es por **scroll infinito**: al llegar al final, se añaden
  automáticamente más artículos sin recargar la página (Turbo Frames/Streams +
  carga diferida por lotes).
- El feed es **global** (igual para todos los visitantes); no requiere sesión.
- Cada artículo muestra el **tiempo transcurrido desde su publicación** en formato
  relativo (p. ej. "hace 3 días", "hace 2 horas"), calculado a partir de
  `published_at`.
- Cada artículo muestra un **resumen**: las **primeras 20 letras** del cuerpo,
  seguidas de "…" cuando el contenido es más largo.
- La pantalla del timeline usa por defecto un **tema oscuro (dark)**: fondo oscuro
  y texto claro, con suficiente contraste para buena legibilidad.
- El tema es **conmutable (toggle claro/oscuro)** mediante un control en la propia
  pantalla del timeline. La preferencia del visitante se **recuerda** entre
  visitas (p. ej. en `localStorage`, gestionado con un controlador Stimulus).
- El toggle aplica **solo al timeline** (vista pública). El panel de
  administración mantiene su tema por defecto.

> **Nota de implementación:** internamente el feed se sirve por lotes usando el
> parámetro `page`; Turbo solicita el siguiente lote al hacer scroll y lo añade al
> final del timeline. La paginación existe a nivel técnico, pero la experiencia del
> visitante es de scroll continuo.

### HU-2.2 Detalle de artículo
> Como **visitante**, quiero leer un artículo completo.

**Criterios de aceptación:**
- Se muestra título, autor, fecha, categoría, etiquetas, cuerpo e imagen.
- Se muestran los comentarios aprobados.

### HU-2.3 Filtrar artículos por categoría/etiqueta
> Como **visitante**, quiero filtrar los artículos por categoría o etiqueta para
> encontrar contenido relevante.

**Criterios de aceptación:**
- Las categorías y etiquetas mostradas en cada artículo son enlaces a su listado.
- El listado de artículos (portada) admite filtrar por **categoría**, **etiqueta**
  y/o **autor** mediante parámetros de consulta (`?category=...&tag=...&author=...`).
- Los filtros se pueden **combinar** (p. ej. artículos de una categoría, con una
  etiqueta y de un autor determinados).
- Solo se muestran artículos **publicados**.
- El resultado conserva el **scroll infinito** del timeline y muestra el filtro
  activo.
- Existe una forma de **limpiar** los filtros y volver al timeline completo.
- Los filtros se aplican mediante Turbo Frames para actualizar el timeline sin
  recargar toda la página.

### HU-2.4 Búsqueda
> Como **visitante**, quiero buscar artículos por palabra clave.

**Criterios de aceptación:**
- La búsqueda recorre título y cuerpo de artículos publicados.

## Épica 3 — Comentarios

### HU-3.1 Comentar
> Como **visitante**, quiero comentar un artículo.

**Criterios de aceptación:**
- Puedo escribir un comentario con mi nombre y texto.
- El comentario queda pendiente de moderación.
- Con Turbo Streams aparece sin recargar tras ser aprobado.

### HU-3.2 Moderar comentarios
> Como **administrador**, quiero aprobar o eliminar comentarios.

**Criterios de aceptación:**
- Veo una lista de comentarios pendientes.
- Puedo aprobarlos o eliminarlos.

## Épica 4 — Autenticación y administración

### HU-4.1 Iniciar sesión
> Como **autor/admin**, quiero autenticarme para gestionar contenido.

**Criterios de aceptación:**
- Login con email y contraseña (`has_secure_password`).
- Las secciones de administración requieren sesión.

### HU-4.2 Panel de administración
> Como **autor/admin**, quiero un panel para gestionar mi contenido.

**Criterios de aceptación:**
- Acceso a CRUD de artículos, categorías, etiquetas y comentarios.
- Los autores solo ven su propio contenido; el admin ve todo.

## Épica 5 — Gestión de usuarios (administrador)

### HU-5.1 Dar de alta usuarios
> Como **administrador**, quiero crear nuevas cuentas de usuario.

**Criterios de aceptación:**
- Puedo introducir nombre, email, rol (`author`/`admin`) y contraseña inicial.
- El email debe ser único y válido.
- El usuario queda activo (`active = true`) y puede iniciar sesión.

### HU-5.2 Dar de baja usuarios
> Como **administrador**, quiero dar de baja a un usuario.

**Criterios de aceptación:**
- La baja es **lógica** (`active = false`): se conservan sus artículos y comentarios.
- Un usuario dado de baja no puede iniciar sesión.
- Puedo volver a reactivarlo (alta de nuevo).
- No puedo darme de baja a mí mismo (protección del último admin).

### HU-5.3 Listar y editar usuarios
> Como **administrador**, quiero ver y editar la lista de usuarios.

**Criterios de aceptación:**
- Veo todos los usuarios con su estado (activo/inactivo) y rol.
- La lista está **paginada** (paginación clásica con controlador de páginas, no
  scroll infinito).
- Puedo editar nombre, email y rol.

## Épica 6 — Gestión de etiquetas (CRUD)

### HU-6.1 CRUD de etiquetas
> Como **autor/admin**, quiero crear, listar, editar y eliminar etiquetas.

**Criterios de aceptación:**
- Puedo **crear** una etiqueta con nombre único (el `slug` se genera solo).
- Puedo **listar** todas las etiquetas, con **paginación** clásica, y ver cuántos
  artículos usan cada una.
- Puedo **editar** el nombre de una etiqueta.
- Puedo **eliminar** una etiqueta; se desasocia de los artículos sin borrarlos.

El **CRUD de categorías** funciona igual (crear, listar con **paginación**, editar
y eliminar), con la diferencia de que una categoría agrupa artículos de forma
exclusiva.

## Matriz de prioridad

| Funcionalidad | Prioridad | Versión |
|---------------|-----------|---------|
| CRUD de artículos | Alta | v1 |
| Estados de publicación | Alta | v1 |
| Portada y detalle | Alta | v1 |
| Filtros de artículos por categoría/etiqueta | Alta | v1 |
| Autenticación | Alta | v1 |
| Gestión de usuarios (alta/baja) | Alta | v1 |
| CRUD de categorías | Media | v1 |
| CRUD de etiquetas | Media | v1 |
| Comentarios + moderación | Media | v1 |
| Búsqueda | Media | v1 |
| Feed RSS / sitemap | Baja | v2 |
