# 08 — Despliegue

El proyecto está preparado para desplegarse como **contenedor Docker** usando
**Kamal**, con **Thruster** como acelerador HTTP delante de Puma.

## Componentes

| Herramienta | Rol |
|-------------|-----|
| Docker | Empaqueta la app en una imagen reproducible. |
| Kamal | Orquesta el despliegue en uno o varios servidores. |
| Thruster | Caché/compresión HTTP y X-Sendfile delante de Puma. |
| Puma | Servidor de aplicaciones Ruby. |

## Imagen Docker

El `Dockerfile` de la raíz produce una imagen de producción optimizada
(multi-stage, usuario no-root). Para construirla y probarla localmente:

```bash
docker build -t blog .
docker run -p 80:80 \
  -e RAILS_MASTER_KEY=$(cat config/master.key) \
  -e DATABASE_URL=postgres://blog:blog_password@host:5432/blog_production \
  blog
```

> Para desarrollo local, la base de datos PostgreSQL se levanta con el
> `docker-compose.yml` de la raíz (ver [03-setup.md](03-setup.md)). Ese compose
> es **solo para desarrollo**; en producción se usa Kamal.

## Despliegue con Kamal

La configuración vive en `config/deploy.yml`. Pasos típicos:

```bash
# Primer despliegue (instala dependencias en el servidor)
kamal setup

# Despliegues posteriores
kamal deploy

# Ver logs / estado / consola remota
kamal app logs
kamal app exec "bin/rails console"
```

### Configuración requerida en `config/deploy.yml`
- Nombre de la imagen y registro de contenedores.
- Hosts (IP/dominio) de los servidores.
- Variables de entorno y secretos (`RAILS_MASTER_KEY`, `DATABASE_URL`).
- Accesorio (accessory) de **PostgreSQL** o un servicio gestionado externo.
- Volumen persistente para los datos de PostgreSQL y para `storage/`
  (Active Storage).

## Persistencia con PostgreSQL

En producción la base de datos es **PostgreSQL**. Opciones:

1. **PostgreSQL gestionado** (recomendado para producción): un servicio externo
   (p. ej. del proveedor cloud). La app se conecta vía `DATABASE_URL`.
2. **PostgreSQL como accessory de Kamal**: Kamal levanta un contenedor de
   PostgreSQL junto a la app. En este caso es **crítico** montar un volumen
   persistente para `/var/lib/postgresql/data`.

En ambos casos, asegurar volumen persistente para:
- Los datos de PostgreSQL (si se autohospeda).
- La carpeta `storage/` de Active Storage.

> Las colas, caché y cable (Solid Queue/Cache/Cable) viven en PostgreSQL, por lo
> que su persistencia queda cubierta por la propia base de datos.

## Migraciones en despliegue

Kamal ejecuta las migraciones como parte del proceso de arranque. Verificar que
`bin/rails db:prepare` o `db:migrate` corre antes de exponer la nueva versión.

## Lista de verificación pre-producción

- [ ] `RAILS_MASTER_KEY` y `DATABASE_URL` configuradas de forma segura.
- [ ] PostgreSQL accesible (gestionado o accessory) con volumen persistente.
- [ ] Backups automáticos de PostgreSQL (`pg_dump` programado o backups del proveedor).
- [ ] Volumen persistente para `storage/` (Active Storage).
- [ ] `bin/brakeman` y `bundler-audit` sin hallazgos críticos.
- [ ] Dominio y certificado TLS configurados.
- [ ] Variables de entorno de producción revisadas.
