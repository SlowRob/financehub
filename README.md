# FinanceHub

App web instalable (PWA) para llevar cuentas, movimientos, plan de pagos del mes y presupuestos.
Los usuarios entran con correo y contraseña; los datos se guardan en Supabase y cada persona solo ve los suyos.

- App: https://slowrob.github.io/financehub/
- En iPhone: abrir el enlace en Safari → Compartir → **Agregar a pantalla de inicio**.

## Estructura

| Archivo | Para qué |
|---|---|
| `index.html` | La app completa (interfaz y lógica) |
| `sw.js` | Guarda la app en el teléfono para abrir sin conexión. Cambia `VERSION` en cada publicación. |
| `manifest.webmanifest`, `icons/` | Nombre, ícono y modo pantalla completa al instalarla |
| `vendor/supabase-2.119.0.js` | Cliente de Supabase (copia local, versión fija) |
| `supabase/schema.sql` | Tabla `fh_state` con seguridad por usuario y la función `delete_my_account` |

## Configuración de Supabase

1. SQL Editor → pegar y ejecutar `supabase/schema.sql`.
2. Authentication → URL Configuration: *Site URL* `https://slowrob.github.io/financehub/` y agregarla también en *Redirect URLs*.

La clave publicable que está en `index.html` es pública por diseño; la seguridad la dan las políticas RLS de `schema.sql`.
