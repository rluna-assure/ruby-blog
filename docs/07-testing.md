# 07 — Estrategia de pruebas

El proyecto usa el framework de pruebas integrado de Rails (**Minitest**) junto
con **Capybara** y **Selenium** para pruebas de sistema.

## Tipos de prueba

| Tipo | Carpeta | Qué cubre |
|------|---------|-----------|
| Modelos | `test/models/` | Validaciones, relaciones y métodos de negocio. |
| Controladores / Integración | `test/controllers/`, `test/integration/` | Flujos de petición/respuesta y autorización. |
| Sistema | `test/system/` | Flujos completos en navegador (Capybara + Selenium). |
| Ayudantes / Trabajos | `test/helpers/`, `test/jobs/` | Helpers de vista y trabajos en segundo plano. |

## Casos de prueba clave

### Modelos
- `Post` exige título y slug único; no es público si está en borrador.
- `User` exige email único y válido; autentica con contraseña correcta.
- `Comment` requiere cuerpo; por defecto `approved = false`.

### Integración / controladores
- Un visitante no puede acceder a `/admin` sin sesión.
- Un autor solo puede editar sus propios artículos.
- Crear un comentario lo deja pendiente de moderación.

### Sistema
- Publicar un artículo y verlo en la portada.
- Filtrar artículos por categoría.
- Buscar un artículo por palabra clave.
- Comentar un artículo y verlo tras aprobación.

## Ejecución

```bash
bin/rails test           # Pruebas unitarias y de integración
bin/rails test:system    # Pruebas de sistema (navegador)
bin/rails test:all       # Todo
```

## Datos de prueba

- Usar **fixtures** (`test/fixtures/*.yml`) para datos base reproducibles.
- Alternativamente, factories si se añade `factory_bot` más adelante.

## Calidad y seguridad (CI)

Además de las pruebas, se recomienda ejecutar en cada cambio:

```bash
bin/rubocop                 # Estilo (rubocop-rails-omakase)
bin/brakeman               # Vulnerabilidades de seguridad
bundle exec bundler-audit  # Dependencias con CVE conocidos
```

Estas comprobaciones se integran en el pipeline de [.github/](../.github/) si se
configura GitHub Actions.
