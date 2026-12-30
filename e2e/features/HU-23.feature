# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-23.md
@web @HU-23
Característica: HU-23 · Exportar entrenamientos
  Como persona que entrena, quiero exportar sesiones individuales o el historial local para trasladar resultados a otra herramienta sin duplicarlos.

  @E2E-23-F01 @pendiente
  Escenario: F01 · Mantener el identificador al exportar (RF-20).
    Dado Elijo una sesión guardada con nota y RIR.
    Cuando La descargo dos veces en JSON.
    Entonces Ambos archivos contienen el mismo identificador y los mismos resultados que el detalle.

  @E2E-23-F02 @pendiente
  Escenario: F02 · Limitar el historial exportado (RF-20, RF-27).
    Dado Existen dos sesiones locales, un borrador y cinco resúmenes externos.
    Cuando Exporto el historial.
    Entonces El archivo conserva solo las dos sesiones y las decisiones parciales correspondientes.

  @E2E-23-F03 @pendiente
  Escenario: F03 · Preparar el traslado opcional a tabla (RF-27).
    Dado Un archivo contiene dos series medidas, omisiones, revisiones y descansos.
    Cuando Solicito la conversión opcional a CSV.
    Entonces El resultado tiene dos filas de datos con las unidades originales y ninguna fila inventada.

  @E2E-23-F04 @pendiente
  Escenario: F04 · Evitar una exportación vacía engañosa (RF-20).
    Dado Solo hay referencias importadas.
    Cuando Consulto la exportación de sesiones locales.
    Entonces Se indica que no hay sesiones nuevas para trasladar.

  @E2E-23-F05 @recorrido
  Escenario: F05 · Comprobar el alcance de una exportación (RF-20).
    Dado Hay dos sesiones locales y una está seleccionada para exportar.
    Cuando Abro Exportar entrenamientos y solicito el JSON de la sesión seleccionada.
    Entonces Antes de descargar identifico la sesión incluida. El archivo entregado contiene únicamente esa sesión y se indica que la descarga se inició.

  @E2E-23-N01 @pendiente
  Escenario: N01 · Distinguir descarga de importación externa (RNF-10).
    Dado Inicio una descarga desde el historial.
    Cuando Reviso su estado.
    Entonces El mensaje se limita a la descarga y no da por actualizada ninguna hoja externa.

  @E2E-23-N02 @pendiente
  Escenario: N02 · Exportar bajo control del usuario (RNF-06).
    Dado Conservo una sesión local y observo el tráfico de red.
    Cuando Descargo la sesión sin abrir servicios externos.
    Entonces No se envían resultados ni notas y el archivo queda bajo control del usuario.

  @E2E-23-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para exportar entrenamientos en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-23-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Historial» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Exportar entrenamientos → Descargar JSON» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-23-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Exportar la sesión seleccionada» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Las opciones de sesión e historial anuncian su alcance y selección. El botón de descarga identifica el formato. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
