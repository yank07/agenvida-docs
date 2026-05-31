# Agenvida — Estado de Implementación
### *Documento vivo · Actualizado al 30 de mayo de 2026*

> **Referencia:** Este documento complementa `PRODUCT.md` y el `Agenvida PRD.md`.
> Para cada feature del PRD, indica qué está hecho, qué está parcial y qué falta.

---

## Resumen ejecutivo

| Área | Estado | % estimado |
|---|---|---|
| Autenticación | ⚠️ Parcial | 70% |
| Propósitos (CRUD) | ✅ Completo | 95% |
| Marcación diaria | ✅ Completo | 90% |
| Reglas de frecuencia (Hoy) | ⚠️ Parcial | 50% |
| F1 · Hoy | ⚠️ Parcial | 80% |
| F2 · Vínculos | ✅ Completo | 95% |
| F3 · Mis propósitos | ✅ Completo | 95% |
| F4 · Crear / Editar | ✅ Completo | 90% |
| F5 · Reporte mensual | ✅ Completo | 90% |
| F6 · Recordatorios | ❌ Sin iniciar | 0% |
| F7 · Onboarding | ❌ Sin iniciar | 0% |
| F8 · Cuenta / Sync | ❌ Sin iniciar | 0% |
| Oraciones / Contenido | ❌ Sin iniciar (frontend) | 10% |
| Perfil de usuario | ❌ Sin iniciar (frontend) | 15% |
| Offline-first | ❌ Sin iniciar | 0% |
| Export / Compartir | ❌ Sin iniciar | 0% |
| Restablecimiento de contraseña | ❌ Sin iniciar (frontend) | 20% |

---

## Autenticación

### ✅ Implementado
- Login con email + contraseña (JWT)
- Registro con nombre, apellido, email, username, contraseña
- Persistencia de sesión (SecureStore en nativo, localStorage en web)
- Logout con invalidación del token en el servidor
- Refresh automático de tokens (interceptor en Axios)
- Guard de rutas: redirige a login si no está autenticado

### ❌ Falta
- **Restablecimiento de contraseña** — el backend lo soporta vía `dj-rest-auth` pero no hay UI en la app
- Verificación de email al registrarse
- Login social (Facebook — backend configurado, nunca probado)
- Pantalla de perfil (el modelo `UserProfile` existe en el backend con campos `ideal_personal`, `reafirmar`, `liberar`, `adquirir`, pero no hay pantalla en la app)

---

## F1 · Hoy

### ✅ Implementado
- Lista todos los propósitos activos del usuario
- Fecha de hoy en español, formateada ("Martes 30 de mayo")
- Contador de progreso: "Llevás X de Y propósitos cumplidos"
- Chips de filtro por vinculación (Dios / Demás / Cosas / Vos mismo)
- Botones **[+] / [−]** circulares para marcar cada propósito (100 / 0)
- FAB `+` para crear un propósito nuevo sin salir de la pantalla
- Pull-to-refresh

### ⚠️ Parcial — Brecha crítica
- **Reglas de frecuencia no aplicadas.** Un propósito "Semanal" con días `[L, M]` aparece todos los días, incluyendo sábado y domingo. La lógica correcta sería mostrar un propósito solo en los días/periodos en que aplica, y ocultarlo si ya fue completado en su periodo.
  - El campo `frecuencia` y `dias_semana` se guardan correctamente en el backend pero el frontend los ignora al construir la lista del día.

### ❌ Falta
- Lógica "ya cumplido esta semana/mes": propósitos semanales/mensuales deberían desaparecer de Hoy una vez marcados positivos en su periodo
- Anillo de progreso global del día (del PRD, sección F1)
- Sección colapsable "Ya cumplidos" para propósitos semanales/mensuales completados

---

## F2 · Vínculos

### ✅ Implementado
- Grilla 2×2 con las 4 vinculaciones canónicas (con colores del PRD)
- Cada tarjeta muestra: numeral romano, nombre, progreso "N/M HOY", anillo de progreso
- Tarjeta seleccionada se resalta con el color de la vinculación
- Lista de propósitos de la vinculación seleccionada (con barra de color lateral)
- Botón `[+]` en cada propósito para marcar como positivo directamente desde aquí
- FAB `+` para crear propósito (pre-selecciona la vinculación activa)

### ⚠️ Parcial
- El botón `[+]` solo marca como positivo (100). No hay botón `[−]` para marcar como negativo desde esta pantalla.

---

## F3 · Mis propósitos

### ✅ Implementado
- Lista completa de propósitos activos, agrupados por vinculación
- Filtro segmentado: Todos / Diario / Semanal / Mensual
- **Tap** → abre el modal en modo edición (pre-rellena todos los campos)
- **Long press** → confirma y elimina
- FAB `+` → crea nuevo propósito
- Conteo de propósitos activos en el encabezado

### ❌ Falta
- Archivar propósito (soft-delete: `activo=false`) desde la UI — actualmente solo existe borrado permanente
- Reordenar propósitos manualmente (drag & drop)
- Filtro por vinculación además del de frecuencia

---

## F4 · Crear / Editar propósito

### ✅ Implementado (componente compartido `PropositoModal`)
- Campo **Propósito** (texto principal)
- Campo **Detalle** (opcional, ej. "15 min")
- Selector de **Frecuencia**: Diario / Semanal / Mensual
- Selector de **Días** (L M M J V S D) — visible para Diario y Semanal; vacío = todos los días
- Selector de **Vinculación** (radio visual con colores canónicos)
- Modal reutilizable desde Hoy, Vínculos y Mis propósitos
- Guarda en modo creación (`POST`) o edición (`PATCH`) según contexto

### ❌ Falta
- Campo de **Recordatorio** (switch + time picker para notificación)
- Vista previa de cuándo aparecerá el propósito en "Hoy"
- Validación de formulario más completa (ej. límite de 80 caracteres)

---

## F5 · Reporte mensual

### ✅ Implementado
- Selector de mes con navegación ‹ ›
- **KPIs**: promedio global %, racha (días consecutivos ≥50%), días con datos
- **Por vinculación**: barras de color con % promedio, ordenadas de mayor a menor
- **Por propósito**: barras con código de color por rendimiento
- **Evolución diaria**: sparkline de barras para todos los días del mes
- Microcopy motivacional según el promedio global
- Excluye marcaciones con valor `-1` ("no recuerdo") del cálculo

### ❌ Falta
- **Exportar / Compartir** el reporte (PDF, imagen o texto) — del PRD, sección F5
- Tendencias multi-mes (comparar meses anteriores)
- Fracción exacta por propósito (ej. "28/30 días") según frecuencia esperada
- Indicador visual de "mes en progreso" vs mes cerrado

---

## F6 · Recordatorios

### ❌ Sin iniciar
- No hay código de notificaciones en la app (`expo-notifications` no está instalado)
- No hay configuración de hora de recordatorio en la UI
- No hay recordatorio global diario ni recordatorio por propósito

---

## F7 · Onboarding

### ❌ Sin iniciar
- Los usuarios nuevos llegan directo a la pantalla Hoy sin contexto
- No hay slides de bienvenida
- No hay guía de creación del primer propósito
- No hay configuración inicial de recordatorio

---

## F8 · Cuenta y sincronización

### ❌ Sin iniciar — Planificado para post-MVP
- El MVP usa backend propio (no es local-only como originalmente planeado en el PRD)
- No hay multi-dispositivo explícito, pero al usar el mismo login ya funciona en cualquier dispositivo
- No hay exportación de datos del usuario

---

## Oraciones / Contenido

### Backend ✅
- Modelo `Oracion` con contenido HTML (TinyMCE)
- Endpoint de solo lectura: `GET /api/content/oraciones/`

### Frontend ❌
- No hay pantalla ni llamada API en la app
- No hay navegación hacia el contenido

---

## Perfil de usuario

### Backend ✅ (parcial)
- Modelo `UserProfile` con: `ideal_personal`, `reafirmar`, `liberar`, `adquirir`, `country`, `language`
- Endpoint `GET/PUT /api/auth/profile/`

### Frontend ❌
- No hay pantalla de perfil en la app
- No hay forma de ver ni editar estos campos desde el celular

---

## Infraestructura y calidad

### ✅ Implementado
- API REST completa (Django 5.1 + DRF + SimpleJWT)
- React Native + Expo 56 (iOS, Android, Web)
- Migraciones de base de datos al día (5 migraciones)
- Ambos repos en GitHub (`yank07/agenvida-api`, `yank07/agenvida-mobile`)
- `.gitignore` con secretos excluidos, `.env.example` documentado
- TypeScript sin errores

### ❌ Falta
- **Offline-first**: cada marcación requiere conexión. Sin cola local ni sync posterior
- **Tests**: no hay tests unitarios ni de integración en ninguno de los dos proyectos
- **CI/CD**: no hay pipeline de integración o deploy automático
- **Deploy**: el backend corre solo en localhost (no hay producción)
- **Base de datos de producción**: SQLite en desarrollo; no hay PostgreSQL configurado
- **Variables de entorno de producción**: `production.py` existe pero sin configurar

---

## Próximos pasos sugeridos (por impacto)

| Prioridad | Feature | Impacto |
|---|---|---|
| 🔴 Alta | Reglas de frecuencia en Hoy (`diasSemana` + periodo semanal/mensual) | Core del producto |
| 🔴 Alta | Restablecimiento de contraseña (UI) | Crítico para producción |
| 🔴 Alta | Deploy del backend (Railway / Render) | Necesario para uso real |
| 🟡 Media | F6 Recordatorios (push notifications) | Principal driver de retención |
| 🟡 Media | F7 Onboarding (3–4 pantallas) | Experiencia de primer usuario |
| 🟡 Media | Pantalla de perfil (campos espirituales) | Diferenciador del producto |
| 🟡 Media | Pantalla de Oraciones | Diferenciador vs otros habit trackers |
| 🟢 Baja | Archivar propósito (en vez de solo borrar) | Preserva historial |
| 🟢 Baja | Exportar reporte mensual (PDF / imagen) | Feature del PRD |
| 🟢 Baja | Tests automatizados | Calidad a largo plazo |

---

*Generado el 30 de mayo de 2026 · Basado en revisión directa del código fuente.*
