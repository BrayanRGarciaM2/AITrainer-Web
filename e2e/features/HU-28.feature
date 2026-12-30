# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-28.md
@web @HU-28
Característica: HU-28 · Actualizar el plan desde JSON
  Como persona que entrena, quiero cargar una nueva versión del plan para cambiar mis próximas rutinas sin reescribir el pasado.

  @E2E-28-F01 @pendiente
  Escenario: F01 · Aplicar el nuevo plan a sesiones futuras (RF-26).
    Dado El plan A incluye un ejercicio y B lo sustituye.
    Cuando Cargo el plan compatible B e inicio una nueva sesión.
    Entonces Veo el ejercicio de B y la sesión identifica esa versión.

  @E2E-28-F02 @pendiente
  Escenario: F02 · Respetar los resultados históricos (RF-26).
    Dado Hay una sesión cerrada con la versión A.
    Cuando Activo B y vuelvo a exportar la sesión cerrada.
    Entonces Resultados, identificador, fecha, duración y referencia a A coinciden con el original.

  @E2E-28-F03 @pendiente
  Escenario: F03 · Respetar la copia del borrador (RF-26).
    Dado Un borrador conserva las cargas y la guía generada con el catálogo de A.
    Cuando Actualizo a B y reanudo.
    Entonces Se mantienen los ejercicios, la guía, las cargas y la posición de A hasta terminar.

  @E2E-28-F04 @recorrido
  Escenario: F04 · Comparar versiones antes de activar un plan (RF-26).
    Dado La versión 1 tiene una sesión en borrador y la versión 2 ya está seleccionada y validada.
    Cuando Abro Actualizar plan y activo la nueva versión.
    Entonces Antes de confirmar veo la versión actual, la propuesta y el efecto sobre el borrador. Se confirma la versión 2 para la próxima sesión.

  @E2E-28-N01 @pendiente
  Escenario: N01 · Rechazar versiones desconocidas sin pérdida (RNF-08).
    Dado El archivo declara una versión no admitida.
    Cuando Intento activar el nuevo plan.
    Entonces Se indica la incompatibilidad y al volver a abrir permanece el anterior con sus sesiones.

  @E2E-28-N02 @pendiente
  Escenario: N02 · Validar el archivo antes de activarlo (RNF-09).
    Dado Una rutina tiene ejercicios incompletos o referencias inseguras.
    Cuando Intento actualizar el plan.
    Entonces La aplicación identifica el problema y no sustituye silenciosamente el plan válido.

  @E2E-28-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para actualizar el plan desde JSON en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-28-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Datos y respaldos» con los datos de F04 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Actualizar plan → Activar nueva versión» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F04 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-28-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Activar una versión compatible ya seleccionada» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Las versiones tienen etiquetas de actual y propuesta. La explicación del efecto sobre el historial se lee antes del botón de activación. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
