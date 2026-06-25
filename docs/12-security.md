# 12 — Seguridad

Documento que consolida las medidas de seguridad de la aplicación, repartidas
antes entre varios documentos. Sirve como referencia única.

## Autenticación

- Login con **`has_secure_password`** (Active Model) + gema **`bcrypt`**: las
  contraseñas se almacenan como **hash**, nunca en texto plano.
- Un usuario **dado de baja** (`active = false`) **no puede iniciar sesión**
  (baja lógica que preserva su autoría).

Ver [04-data-model.md](04-data-model.md) y [11-dependencies.md](11-dependencies.md).

## Autorización (control de acceso)

- Todo el área `/admin` está protegida por **`Admin::BaseController`** con un
  `before_action` que exige sesión.
- Autorización **por rol** (`user` / `author` / `admin`):
  - Un **`user`** (lector registrado) solo puede comentar autenticado; no accede
    al panel ni crea artículos.
  - Un **`author`** solo puede ver y editar **sus propios** artículos.
  - El **`admin`** gestiona todo el contenido y el alta/baja de usuarios.
- Un administrador **no puede darse de baja a sí mismo** (protección del último
  admin).

Ver [05-features.md](05-features.md) y [06-routes.md](06-routes.md).

## Protecciones del framework (Rails por defecto)

- **CSRF:** tokens en formularios (activado por defecto).
- **XSS:** escapado automático de la salida en las vistas ERB.
- **SQL injection:** uso de Active Record con consultas parametrizadas.
- Validar y sanear toda entrada de usuario.
- Usar siempre los helpers de Rails contra CSRF y XSS (activos por defecto).

## Gestión de secretos

**Fase actual (`.env`):**
- La configuración y los secretos locales viven en un archivo **`.env`** cargado
  con `dotenv-rails`.
- El `.env` **no se versiona** (está en `.gitignore`); solo se versiona la
  plantilla **`.env.example`** sin valores reales.
- En producción los secretos (incluida `DATABASE_URL`) se pasan por variables de
  entorno.

**Fase posterior (credenciales cifradas) — pendiente:**
- Migrar los secretos a las **credenciales cifradas** de Rails
  (`config/credentials.yml.enc`) protegidas con `RAILS_MASTER_KEY`.
- **Nunca** versionar `config/master.key` ni credenciales en claro.

Ver [03-setup.md](03-setup.md), [11-dependencies.md](11-dependencies.md) y
[08-deployment.md](08-deployment.md).

## Análisis y auditoría

- **Brakeman:** análisis estático de vulnerabilidades.
- **bundler-audit:** detecta CVE conocidos en las dependencias.
- Ejecutar `brakeman` y `bundler-audit` periódicamente (idealmente en CI, en cada
  cambio).

Ver [07-testing.md](07-testing.md).

## Moderación de contenido

- Los **comentarios** se crean con `approved = false` y requieren **moderación**
  del administrador antes de mostrarse públicamente, lo que mitiga spam y contenido
  no deseado.

Ver [05-features.md](05-features.md).

## Despliegue

- Imagen **Docker con usuario no-root**.
- Despliegue con **Kamal**; secretos vía variables de entorno.
- **TLS** configurado (incluido en el checklist pre-producción).
- Volúmenes y backups de la base de datos protegidos.

Ver [08-deployment.md](08-deployment.md).

## Recomendaciones pendientes

Medidas aún no implementadas que conviene añadir para un blog con login:

- **Rate limiting / throttling** en login y creación de comentarios.
- **Política de contraseñas** (longitud mínima, complejidad).
- **Bloqueo tras varios intentos fallidos** de login.
- **Cabeceras de seguridad** (Content-Security-Policy, etc.).
- **CAPTCHA** o similar en el formulario público de comentarios.
