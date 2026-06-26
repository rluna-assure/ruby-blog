# 14 — Troubleshooting

Problemas reales encontrados durante la implementación y cómo se resolvieron.

## Editar una migración ya aplicada no cambiaba el esquema

### Síntoma

Tras corregir columnas en archivos de migración ya ejecutados (p. ej. renombrar
`mail` → `email`, cambiar `role` de `string` a `integer`), la base de datos y
`db/schema.rb` **seguían mostrando el estado viejo**. Un `bin/rails db:migrate`
normal **no imprimía nada** y `db:migrate:status` marcaba todo como `up`.

Al recrear la base (`db:drop db:create`), las tablas **reaparecían con el esquema
antiguo** incluso antes de correr `db:migrate`.

### Causa raíz

Dos cosas se combinaban:

1. **Una migración ya aplicada no se vuelve a ejecutar.** Rails compara el
   *timestamp* del archivo contra la tabla `schema_migrations`; si ya está
   registrado, lo **salta**. Editar el archivo no lo "re-ejecuta".

2. **La recreación de la base cargaba `db/schema.rb` (estado viejo) en vez de
   ejecutar las migraciones.** `schema.rb` es un archivo *generado* y era la
   fuente que se estaba cargando, así que reimponía el esquema antiguo (`mail`,
   `role` string, etc.) y volvía a marcar todas las versiones como aplicadas.

Resultado: las ediciones de los archivos de migración **nunca llegaban a correr**
contra una base limpia.

### Solución que funcionó

Eliminar el `schema.rb` obsoleto para que **nada pueda recargarlo**, recrear la
base y ejecutar `db:migrate` como **invocación separada** (no encadenada), con
Bootsnap deshabilitado para descartar bytecode de migraciones cacheado:

```bash
rm db/schema.rb
ruby bin/rails db:drop db:create
DISABLE_BOOTSNAP=1 ruby bin/rails db:migrate
```

Sin `schema.rb` presente, `db:migrate` **ejecuta los archivos de migración**
reales (con las columnas corregidas) y al terminar **regenera un `schema.rb`
correcto**.

### Qué aportó cada parte

| Acción | Efecto |
|--------|--------|
| **`rm db/schema.rb`** | **Decisivo.** Impide que la recreación cargue el esquema viejo; obliga a migrar desde los archivos. |
| `db:migrate` como invocación separada | Evita el no-op que ocurría al encadenar `db:drop db:create db:migrate` en un solo comando. |
| `DISABLE_BOOTSNAP=1` | Descarta que se ejecute una versión compilada/cacheada antigua de la migración. |

### Cómo evitarlo en el futuro

- **No edites migraciones ya aplicadas** salvo en desarrollo temprano. Si el
  esquema ya está estable, crea una **migración nueva** (`bin/rails g migration
  ...`) para cambiarlo.
- Si necesitas reconstruir desde cero en desarrollo (base sin datos que importen),
  usa la secuencia de arriba.
- `db/schema.rb` es **generado**: nunca lo edites a mano; corrige la migración y
  deja que Rails lo regenere.

## Avisos no críticos en este entorno (Windows + Ruby 4.0)

- **`reline` / `fiddle`:** la consola IRB necesita `fiddle`, que dejó de ser gema
  por defecto en Ruby 4.0. Solución: `gem "fiddle", platforms: %i[windows]` en el
  `Gemfile`. (Para scripts puntuales, `bin/rails runner` no usa `reline` y evita
  el problema.)
- **`VIPS-WARNING ... unable to load vips-*.dll`:** advertencias de `libvips`
  (usada por `image_processing`) por módulos opcionales (heif, jxl, magick…) no
  presentes. **No bloquean** la app ni las migraciones; solo afectan a formatos de
  imagen avanzados.
