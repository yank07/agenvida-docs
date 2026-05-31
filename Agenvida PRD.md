# Agenvida — App móvil · PRD (Product Requirements Document)

> **El horario espiritual digital:** una herramienta de autoeducación que ayuda a la persona a vivir su proyecto de vida en las cuatro vinculaciones, marcando día a día sus propósitos.

| | |
|---|---|
| **Versión** | 1.0 — MVP |
| **Plataforma** | iOS (luego Android) |
| **Audiencia** | Jóvenes adultos (20–35) |
| **Idioma** | Español (voseo rioplatense) |
| **Estado** | Listo para desarrollo |

**Referencias de diseño:** `Mockups/` (6 PNGs hi-fi: hoy, vinculacion, mis propositos, nuevo proposito, Editar proposito, reporte) · `Agenvida App - Standalone.html` · `Brand Guideline`.

---

## 1. Visión del producto

Agenvida digitaliza el **horario espiritual**: un método de autoeducación de la pedagogía kentenijiana (P. José Kentenich / Movimiento de Schoenstatt) que tradicionalmente se llevaba en un "librito" físico. El usuario define un conjunto de **propósitos** para el mes y, día tras día, registra si los cumplió.

El mayor obstáculo del método físico es la **constancia** — "acordarse de anotar". La app resuelve exactamente eso con recordatorios, marcación de un toque y reportes que devuelven sentido al esfuerzo.

> **Nota conceptual:** No es un "horario" de horas fijas — las actividades no se realizan a una hora determinada. Tampoco es exclusivamente devocional: incluye lo físico, intelectual y recreativo. Es un sistema de *propósitos por periodo*, no una agenda por hora.

**Objetivos del producto:**

- **Constancia:** que el usuario marque su horario todos los días (métrica norte: días activos / mes).
- **Equilibrio:** que distribuya propósitos entre las 4 vinculaciones, no solo una.
- **Reflexión:** que el reporte mensual alimente la dirección espiritual.

---

## 2. Conceptos & glosario

| Término | Definición |
|---|---|
| **Proyecto de vida** | El conjunto total de propósitos del usuario, organizado por vinculaciones. Es su "regla de vida". |
| **Propósito** | Una intención concreta y repetible (ej. "Oración de la mañana"). Tiene una frecuencia y pertenece a una vinculación. |
| **Vinculación** | Una de las cuatro relaciones esenciales de la persona. Categoriza cada propósito. |
| **Marcación** | El acto de evaluar un propósito en un día. Cinco estados posibles: `positivo` (+), `medio` (~), `negativo` (−), `no recuerdo` (?) o sin marcar (○). Los tres primeros se marcan con los botones [+][~][−] visibles en F1 y F2. `-1` ("no recuerdo") se activa al deseleccionar en un día pasado. |
| **Periodo** | La ventana de cumplimiento de un propósito según su frecuencia: día, semana o mes. |
| **Reporte** | El balance del mes: cumplimiento global, por vinculación y por propósito. Exportable / compartible con el director espiritual. |
| **Recordatorio** | Notificación push que invita a marcar el horario a una hora elegida. |

### Las cuatro vinculaciones

Orden canónico y colores del sistema de diseño (usar como tokens):

| # | Vinculación | id | Color | Abarca |
|---|---|---|---|---|
| I | con Dios | `dios` | `#444CE0` | Oración, sacramentos, lectura espiritual, vida litúrgica. |
| II | con los demás | `demas` | `#2E9B8A` | Familia, amigos, comunidad, servicio, apostolado. |
| III | con las cosas | `cosas` | `#BE8A3C` | Trabajo, estudio, naturaleza, bienes, orden material. |
| IV | con vos mismo | `mismo` | `#7E5BD0` | Lo espiritual, intelectual, físico y recreativo de uno. |

> **Importante:** Las 4 vinculaciones son fijas del sistema — el usuario no las crea ni borra. Solo crea propósitos dentro de ellas.

---

## 3. Principios de diseño

- **Un toque, sin fricción.** Marcar un propósito nunca debe costar más de un tap. La constancia depende de la velocidad.
- **Sereno, no gamificado.** Sin rachas agresivas, badges ni presión. El tono es contemplativo; el feedback, sobrio.
- **Sin culpa.** Marcar "negativo" o dejar sin marcar es información, no castigo. Lenguaje siempre acompañante.
- **Equilibrio visible.** Las 4 vinculaciones siempre presentes y color-codeadas, para que el usuario note desbalances.
- **Offline-first.** Marcar funciona sin conexión; sincroniza después.

**Sistema visual (resumen):**

| | |
|---|---|
| **Tipografía** | Questrial (títulos) · Raleway (cuerpo) · JetBrains Mono (metadatos, fechas, IDs). |
| **Color base** | Midnight `#000258` · Iris `#444CE0` · Periwinkle `#5E61E8` · Crema `#F7F6F2`. |
| **Marca** | Tagline: "Tu horario espiritual. Donde y cuando lo necesites." Numeración romana para vinculaciones. |
| **Modo** | MVP en modo claro (crema). Modo oscuro (midnight) en roadmap. |

---

## 4. Navegación & arquitectura de información

Navegación principal por **tab bar inferior** de 4 destinos, más un **botón flotante (+)** persistente para crear propósitos.

| Tab | Feature | Propósito |
|---|---|---|
| **Hoy** | F1 | Pantalla de inicio. Marcar los propósitos del día. |
| **Vínculos** | F2 | Vista de las 4 vinculaciones y sus propósitos. |
| **Propósitos** | F3 | Gestión completa de la regla de vida (CRUD). |
| **Reporte** | F5 | Balance mensual y exportación. |

El **(+)** abre **F4** (crear propósito) como hoja modal. Tocar un propósito existente en F3 abre F4 en modo edición.

---

## 5. Modelo de datos

Entidades núcleo. Los tipos son orientativos; el agente de desarrollo elige el stack (sugerido: almacenamiento local + sync opcional).

### Entidad · `Vinculacion` (fija, semilla del sistema)

| Campo | Tipo | Notas |
|---|---|---|
| `id` | enum | `dios · demas · cosas · mismo` |
| `orden` | int | 1–4 (orden canónico) |
| `nombre` | string | "con Dios", etc. |
| `color` | string | Hex token |

### Entidad · `Proposito`

| Campo | Tipo | Notas |
|---|---|---|
| `id` | uuid | PK |
| `nombre` | string (1–80) | Requerido. Ej. "Oración de la mañana". |
| `detalle` | string? | Opcional. Ej. "15 min". |
| `vinculacionId` | enum | Requerido. FK a Vinculacion. |
| `frecuencia` | enum | `diario · semanal · mensual` |
| `diasSemana` | int[]? | Solo si `frecuencia=diario/semanal`. 0=Lun … 6=Dom. Default: todos. |
| `recordatorio` | obj? | `{ activo: bool, hora: "HH:mm" }` |
| `activo` | bool | Soft-delete / archivar. Default true. |
| `orden` | int | Orden manual dentro de su grupo. |
| `creadoEn` | datetime | |

### Entidad · `Marcacion`

| Campo | Tipo | Notas |
|---|---|---|
| `id` | uuid | PK |
| `propositoId` | uuid | FK |
| `fecha` | date | Día de la marcación (`YYYY-MM-DD`). |
| `valor` | int? | Ver tabla de estados en §6. Backend numérico: `100` positivo · `50` medio · `0` negativo · `-1` no recuerdo/salteado · `null` = sin registro. Valores `25 · 75` reservados para futuro. |
| `marcadoEn` | datetime | Timestamp real del registro. |

> **Restricción:** Única `Marcacion` por (`propositoId`, `fecha`). Volver a marcar el mismo día sobrescribe el valor. La ausencia de registro = "sin marcar" (distinto de "negativo" y distinto de "no recuerdo").

### Entidad · `Usuario` / `Ajustes`

| Campo | Tipo | Notas |
|---|---|---|
| `id` | uuid | |
| `nombre` | string? | Para saludo y reportes. |
| `recordatorioGlobal` | obj | `{ activo, hora }` — recordatorio diario general. |
| `directorEmail` | string? | Destino por defecto al compartir reporte. |
| `zonaHoraria` | string | Para cálculo de "hoy" y periodos. |

---

## 6. Sistema de marcación

Cada propósito, en su periodo activo, puede tener uno de cinco estados:

| Estado | Glifo | Valor backend | Significado | Peso en reporte |
|---|---|---|---|---|
| **Positivo** | + | `100` | Cumplido conscientemente. | 1 (pleno) |
| **Medio** | ~ | `50` | Cumplido parcialmente. MVP: visible en UI como segundo botón. | 0.5 |
| **Negativo** | − | `0` | No cumplido, evaluado conscientemente. | 0 |
| **No recuerdo / Salteado** | ? | `-1` | El usuario no recuerda si lo hizo, o salteó ese día sin evaluarlo. No es un fracaso declarado. | Excluido del denominador |
| **Sin marcar** | ○ | `null` (sin registro) | El usuario aún no evaluó. | No penaliza el día en curso; días pasados sin marcar cuentan 0. |

> **Distinción clave entre `-1` y `null`:** `null` = "todavía no marqué". `-1` = "ese día ya pasó y no puedo/quiero evaluarlo" — decisión activa, no omisión.

**Interacción de marcado (confirmada en mockups):**

- Tres botones circulares `[+]` `[~]` `[−]` a la derecha de cada propósito, en Hoy y en Vínculos.
- Un tap fija el valor; tocar el botón ya activo lo deselecciona (vuelve a `null`).
- El cambio es inmediato y optimista. Feedback háptico ligero en iOS.
- Los botones no marcados se muestran con contorno punteado; el activo se rellena con el color de la vinculación (Iris Blue para propósitos sin vinculación).

**Cálculo de cumplimiento:**

```
cumplimiento% = (Σ positivo·1 + Σ medio·0.5) / (ocurrencias esperadas) × 100
```

Las ocurrencias "sin marcar" de días *pasados* cuentan como 0 en el denominador del reporte mensual; las del día en curso o futuras no se incluyen.

---

## 7. Frecuencias & periodos

| Frecuencia | Periodo | Aparece en "Hoy" cuando… |
|---|---|---|
| **Diario** | 1 día | El día actual está en `diasSemana` (default: todos los días). |
| **Semanal** | Lun–Dom | Aún no fue marcado positivo en la semana en curso. Opcionalmente fijado a día(s) específico(s). |
| **Mensual** | Mes calendario | Aún no fue marcado positivo en el mes en curso. |

> **Regla de "Hoy":** Un propósito **semanal/mensual** ya cumplido en su periodo desaparece de "Hoy" (o pasa a una sección "Ya cumplido" colapsada). Un propósito **diario** siempre aparece su día, marcado o no.

El inicio de semana es **lunes**. Todos los cálculos de periodo usan la `zonaHoraria` del usuario.

---

## F1 · Hoy

**Pantalla de inicio.** Tab por defecto al abrir la app. Donde sucede la constancia diaria.

**Objetivo:** Permitir marcar, en segundos, todos los propósitos que aplican hoy, y mostrar el avance del día.

**Layout (confirmado en mockup `hoy.png`):**

```
[MARTES 21 · ABRIL]              [anillo 50%]
Hoy
Llevás 3 de 6 propósitos cumplidos.

PROPÓSITOS DE HOY                      6 hoy
┌─────────────────────────────────────────────┐
│ | Adoración nocturna          [+] [~] [−]   │
│   ● CON DIOS · SEMANAL                      │
├─────────────────────────────────────────────┤
│ | Oración de la mañana        [+] [~] [−]   │
│   ● CON DIOS · DIARIO                       │
└─────────────────────────────────────────────┘
                                          [FAB+]
```

**Contenido:**

- **Encabezado:** fecha corta en mayúsculas (ej. `MARTES 21 · ABRIL`), título "Hoy" en tipografía grande.
- **Anillo de progreso** (top-right): círculo con arco de color mostrando `positivos ÷ total` del día. Se actualiza en tiempo real.
- **Resumen:** "Llevás **N de M** propósitos cumplidos." (`N` y `M` en negrita).
- **Chips por vinculación** (opcional, si hay múltiples vinculaciones): dot de color + nombre corto + conteo. Tap → filtra la lista.
- **Label "PROPÓSITOS DE HOY"** + conteo total a la derecha ("6 hoy").
- **Lista de propósitos:** cada fila tiene:
  - Barra lateral de color (vinculación)
  - Nombre del propósito + detalle (si existe, en gris)
  - Tag: `● VINCULACIÓN · FRECUENCIA` (dot de color + texto en caps)
  - **3 botones circulares**: `[+]` positivo · `[~]` medio · `[−]` negativo
  - Botones sin marcar: contorno punteado · botón activo: relleno Iris Blue
- **FAB (+):** bottom-right, abre F4.

**Criterios de aceptación:**

1. Muestra solo los propósitos que aplican hoy según reglas de frecuencia y `diasSemana`.
2. Propósitos semanal/mensual ya marcados positivo en su periodo no aparecen (o van a sección "Ya cumplidos" colapsada).
3. Tocar `[+]`, `[~]` o `[−]` guarda el valor y actualiza el anillo al instante.
4. Tocar el botón activo lo deselecciona (vuelve a sin marcar).
5. El anillo = `positivos ÷ total propósitos del día` (medio cuenta 0.5).
6. Filtro por chip de vinculación funciona como toggle.

---

## F2 · Vinculaciones

**Vista por vinculación.** El equilibrio de la vida, visible.

**Layout (confirmado en mockup `vinculacion.png`):**

```
ABRIL · ESTE MES
Vinculaciones

┌──────────────────┬──────────────────┐
│ I           (83) │ II          (75) │
│ con Dios         │ con los demás    │
│ 2/3 HOY          │ 1/2 HOY          │
├──────────────────┼──────────────────┤
│ III        (100) │ IV          (25) │
│ con las cosas    │ con vos mismo    │
│ 2/2 HOY          │ 0/2 HOY          │
└──────────────────┴──────────────────┘

CON DIOS                               I
┌──────────────────────────────────────────┐
│ | Oración de la mañana    [+] [~] [−]    │
│ | Lectura espiritual       [+] [~] [−]   │
│ | Examen de conciencia     [+] [~] [−]   │
└──────────────────────────────────────────┘
```

**Contenido:**

- **Header:** período en mayúsculas (`ABRIL · ESTE MES`), título "Vinculaciones".
- **Grilla 2×2:** cada tarjeta muestra:
  - Numeral romano (I–IV) en gris pequeño
  - **Anillo de progreso** con arco de color — el % es el **cumplimiento del mes en curso** para esa vinculación
  - Nombre de la vinculación
  - Conteo `N/M HOY` (propósitos marcados positivo hoy / total hoy)
  - Tarjeta seleccionada: fondo relleno con el color de la vinculación, texto blanco
- **Lista de propósitos** de la vinculación seleccionada (mismo diseño que F1):
  - Barra lateral de color, nombre, tag `● VINCULACIÓN · FRECUENCIA`
  - **3 botones** `[+]` `[~]` `[−]` por fila (idéntico a F1)
  - Marcar actualiza el anillo de la tarjeta y el reporte
- **FAB (+)** para crear propósito (pre-selecciona la vinculación activa).

**Criterios de aceptación:**

1. Las 4 tarjetas siempre visibles en orden canónico, con colores del token.
2. Anillo de cada tarjeta = cumplimiento mensual de esa vinculación (no solo el de hoy).
3. `N/M HOY` = propósitos marcados positivo hoy / total de esa vinculación hoy.
4. Tap en tarjeta → la selecciona y despliega la lista de sus propósitos.
5. Marcar desde la lista actualiza el anillo y comparte estado con F1/F5.
6. Vinculación sin propósitos → estado vacío + CTA "Agregar propósito".

---

## F3 · Mis propósitos

**Gestión de la regla de vida.** CRUD completo de propósitos.

**Contenido:**

- **Encabezado** con conteo total de propósitos activos.
- **Filtro segmentado** por frecuencia: Todos · Diario · Semanal · Mensual.
- **Lista agrupada por vinculación** (encabezado con color + nombre + conteo). Cada fila: nombre, detalle, frecuencia, chevron a edición.
- Acciones por fila: **editar** (tap → F4 edición), **archivar/eliminar** (swipe), **reordenar** (drag, opcional).
- **FAB (+)** → F4 crear.

**Historias de usuario:**

- *Como usuario, quiero editar mis propósitos cuando mi vida cambia para que mi regla siga siendo realista.*
- *Como usuario, quiero ver todos mis propósitos agrupados para entender la forma de mi proyecto de vida.*

**Criterios de aceptación:**

1. Lista todos los propósitos `activos`, agrupados por vinculación en orden canónico.
2. **Cuando** selecciono un filtro de frecuencia, **entonces** la lista muestra solo propósitos de esa frecuencia; "Todos" los muestra todos.
3. **Cuando** toco una fila, **entonces** se abre F4 en modo edición con los datos precargados.
4. **Cuando** hago swipe sobre una fila y confirmo, **entonces** el propósito se archiva (`activo=false`) y deja de aparecer en F1/F2; sus marcaciones históricas se conservan para reportes pasados.
5. Eliminar pide confirmación e informa que se conservan los registros históricos.

---

## F4 · Crear / editar propósito

**Formulario de propósito.** Hoja modal. Crear (desde FAB en cualquier pantalla) o editar (desde F3).

**Layout (confirmado en mockups `nuevo proposito.png` y `Editar proposito.png`):**

```
Cancelar    Nuevo propósito    Guardar
─────────────────────────────────────
PROPÓSITO
[ ¿Qué querés proponerte?            ]

FRECUENCIA
[ Diario ]  Semanal   Mensual

[L] [M] [M] [J] [V] [S] [D]   ← todos activos por default

VINCULACIÓN
[ ● con Dios    ]  [ ● con los demás ]
[ ● con las cosas] [ ● con vos mismo ]

RECORDATORIO
[ Avisarme                    (toggle)]
  └─ si activo → time picker (HH:mm)

── Solo en modo edición ──────────────
[ Eliminar propósito ]   ← rojo, destructivo
```

**Campos:**

| Campo | Control | Reglas |
|---|---|---|
| **Propósito** | Texto | Requerido, 1–80 car. Placeholder: "¿Qué querés proponerte?" Autofocus al crear. |
| **Frecuencia** | Segmented 3 opciones | Diario / Semanal / Mensual. Default: Diario. |
| **Días** | 7 círculos L–D | Visible solo si Frecuencia ≠ Mensual. **Default: todos activos** (los 7 rellenos). |
| **Vinculación** | Grilla 2×2 de chips con dot de color | Selección única. Sin selección = sin vinculación. |
| **Recordatorio** | Switch "Avisarme" + time picker | Opcional. Si switch ON → aparece campo de hora (default 07:00). |

**Encabezado:** `Cancelar` (izq) · título · `Guardar` (der, en Iris Blue cuando válido / gris cuando no).

**Criterios de aceptación:**

1. "Guardar" habilitado solo cuando el campo propósito tiene contenido.
2. Seleccionar "Mensual" oculta el selector de días.
3. Al crear: aparece en F1 (si aplica hoy), F2 y F3 inmediatamente.
4. Al editar: cambios se reflejan en todas las vistas sin perder marcaciones históricas.
5. En **modo edición**: al pie del formulario aparece el botón **"Eliminar propósito"** (texto rojo, fondo neutro). Tap → confirmación → elimina el propósito y cierra el modal.
6. Activar recordatorio solicita permiso de notificaciones si aún no fue otorgado.

---

## F5 · Reporte mensual

**Balance del mes.** El cierre reflexivo. Exportable para la dirección espiritual.

**Layout (confirmado en mockup `reporte.png`):**

```
Reporte                    ‹ Abril 2026 ›
──────────────────────────────────────────
┌──────────────────────────────────────────┐
│  (anillo)   CUMPLIMIENTO DEL MES         │  ← Hero card
│    72%       Buen camino.                │     fondo azul oscuro
│              En base a tus marcaciones.  │     texto blanco
└──────────────────────────────────────────┘

MAPA DEL MES          Todas  Dios  Demás  Cosas  Yo
┌────────────────────────────────────────────┐
│  L   M   M   J   V   S   D                │
│  □   □   □   □   □   ■   ■   ← semana 1  │  ← Heatmap
│  ■   ■   ■   ▩   □   □   □   ← semana 2  │     estilo contribution
│  ■   ■   ■   ■   ■   ■   ■               │     graph
│ [20][21] □   □   □   □   □               │
│  □   □   □   □                            │
└────────────────────────────────────────────┘
MENOS  □ ░ ▒ ▓ ■  MÁS

POR VINCULACIÓN
● con Dios        ████████████░░   83%
● con los demás   ████████░░░░░░   75%
● con las cosas   ██████████████  100%
● con vos mismo   ███░░░░░░░░░░░   25%

DETALLE                        cumplimiento
[por propósito...]
```

**Secciones:**

1. **Navegación de mes** en el encabezado de la pantalla: `‹ Abril 2026 ›` (no barra separada).

2. **Hero card** (fondo azul oscuro tipo gradiente, texto blanco):
   - Anillo grande con el % de cumplimiento global del mes
   - Label: `CUMPLIMIENTO DEL MES`
   - Headline motivacional generado según rango de %, sin culpa:
     - ≥ 80%: *"¡Excelente aporte al Capital de Gracias!"*
     - 60–79%: *"Buen camino."*
     - 40–59%: *"Seguimos adelante. Siempre de nuevo."*
     - < 40%: *"Cada día es una nueva oportunidad."*
   - Subtítulo: *"En base a tus marcaciones de hoy."*

3. **Mapa del mes** (contribution-graph estilo GitHub):
   - Grilla de días del mes, organizada por semanas (L a D)
   - Cada celda es un cuadrado coloreado por intensidad de cumplimiento del día (escala 5 niveles: sin dato → gris claro → Iris Blue cada vez más oscuro)
   - Días futuros / sin datos: contorno punteado
   - Hoy: borde destacado
   - **Chips de filtro**: `Todas · Dios · Demás · Cosas · Yo` — al seleccionar uno, el mapa muestra solo el cumplimiento de propósitos de esa vinculación
   - Leyenda: `MENOS □ ░ ▒ ▓ ■ MÁS`

4. **Por vinculación:** barras horizontales con dot de color, nombre, barra de progreso y % numérico.

5. **Detalle:** filas por propósito con nombre, fracción (ej. `28/30`) y barra de cumplimiento.

6. **Exportar / compartir** (acción secundaria): genera PDF o texto, abre hoja de compartir del sistema.

**Lógica de cálculo:** denominador = ocurrencias esperadas en el mes según frecuencia y `diasSemana` (ej. diario L–V en abril = 22 días). Numerador = Σ(positivo·1 + medio·0.5). Días sin marcar pasados cuentan 0. Ver §6.

**Criterios de aceptación:**

1. Hero muestra el % global correcto y la headline motivacional apropiada al rango.
2. El mapa muestra todos los días del mes; la intensidad refleja el cumplimiento de ese día.
3. Filtrar por vinculación en el mapa recalcula las celdas para mostrar solo esa vinculación.
4. Cambiar de mes recalcula todo: hero, mapa y barras.
5. Mes en curso: días futuros en punteado; indica que es un mes en progreso.
6. Mes sin marcaciones: estado vacío explicativo — nunca 0% que parezca fracaso.
7. Tocar "Compartir" genera un documento y abre la hoja de compartir del sistema.

---

## F6 · Recordatorios

**Notificaciones de constancia.** El núcleo de la propuesta de valor: resolver el "acordarse de anotar".

**Tipos:**

- **Recordatorio global diario:** una hora elegida (default 22:00) que invita a marcar el horario. Configurable en Ajustes.
- **Recordatorio por propósito:** hora propia opcional (definido en F4).

**Criterios de aceptación:**

1. La app solicita permiso de notificaciones la primera vez que se activa cualquier recordatorio (no al instalar).
2. El recordatorio global dispara una notificación local a la hora configurada, todos los días activos.
3. El texto es acompañante y sin culpa (ej. "Es momento de marcar tu horario. ¿Cómo te fue hoy?").
4. Tocar la notificación abre directamente F1 (Hoy).
5. Si el usuario revoca el permiso del sistema, la app lo detecta y muestra el estado correcto en Ajustes.

---

## F7 · Onboarding *(Should)*

**Primer proyecto de vida.** Primera apertura. Llevar al usuario de cero a su primer propósito marcado.

**Flujo:**

1. Pantalla de bienvenida: qué es el horario espiritual (1–2 slides, sobrio).
2. Explicación breve de las 4 vinculaciones.
3. **Crear el primer propósito** (versión guiada de F4), idealmente sugiriendo ejemplos por vinculación.
4. Configurar el recordatorio global (hora).
5. Aterrizar en F1 con el primer propósito listo para marcar.

**Criterios de aceptación:**

1. El onboarding aparece solo en la primera apertura (flag persistente).
2. Es saltable; si se salta, el usuario llega a F1 en estado vacío con CTA claro.
3. Al terminar, existe al menos 1 propósito y (si aceptó) un recordatorio configurado.

---

## F8 · Cuenta & sincronización *(Could · post-MVP)*

**Persistencia y sync.** El MVP funciona 100% local. Cuenta y sync son incrementales.

- **MVP:** todo se guarda localmente en el dispositivo. Sin login.
- **Post-MVP:** cuenta (email / Apple / Google), backup en la nube, sync multi-dispositivo.
- Ajustes incluye: nombre, email del director, recordatorio global, exportar datos, (luego) gestión de cuenta.

**Criterios de aceptación (MVP):**

1. Toda la información persiste localmente y sobrevive a cierres y reinicios.
2. La app es completamente funcional sin conexión a internet.

---

## 8. Estados vacíos & errores

| Situación | Comportamiento esperado |
|---|---|
| Sin propósitos (usuario nuevo) | F1/F2/F3 muestran estado vacío con copy acompañante y CTA "Crear tu primer propósito". |
| Todos los propósitos del día marcados | F1 muestra mensaje de cierre sereno (ej. "Tu horario de hoy está completo.") con el anillo al 100%. |
| Una vinculación sin propósitos | Tarjeta en F2 con estado vacío + CTA para agregar a esa vinculación. |
| Mes sin datos en Reporte | Estado vacío explicativo; nunca 0% que parezca fracaso. |
| Permiso de notificaciones denegado | Banner no intrusivo en Ajustes para reactivar; la app sigue funcionando. |
| Fecha cambia con la app abierta (medianoche) | "Hoy" se recalcula al volver a foco; la marcación se asigna al día correcto. |
| Compartir reporte sin app de correo | Fallback a hoja de compartir del sistema / copiar al portapapeles. |

---

## 9. Requisitos no funcionales

- **Plataforma:** iOS primero (objetivo del diseño actual: iPhone). Android en roadmap. Considerar stack multiplataforma.
- **Offline-first:** todas las acciones de marcado y CRUD funcionan sin red.
- **Rendimiento:** marcar debe sentirse instantáneo (<100 ms percibido). Anillos y barras animan suave.
- **Accesibilidad:** hit targets ≥ 44 px; contraste AA; soporte de Dynamic Type; etiquetas para lectores de pantalla en los botones de marcación.
- **Internacionalización:** español rioplatense (voseo) como base; arquitectura lista para i18n.
- **Privacidad:** datos espirituales son sensibles — almacenamiento local cifrado en reposo; nada se envía sin acción explícita del usuario.
- **Zona horaria / fechas:** todos los periodos se calculan en la zona horaria del usuario; semana inicia el lunes.

---

## 10. Fuera de alcance (MVP) & roadmap

**Fuera del MVP:**

- Modo oscuro (midnight).
- Cuenta, sync en la nube y multi-dispositivo (F8 post-MVP).
- Estadísticas avanzadas / tendencias multi-mes.
- Compartir social, comunidad o grupos.
- Versículo del día dinámico (puede entrar como contenido estático simple si se desea).
- Plantillas de propósitos por estado de vida.

**Prioridad de entrega (sugerida):**

| Fase | Incluye |
|---|---|
| **MVP** | F1, F2, F3, F4, F5, F6, F7 — local, modo claro, iOS. |
| **v1.1** | Modo oscuro, mejoras de reporte, tweaks de marcado. |
| **v2** | F8 (cuenta + sync), Android, estadísticas. |
