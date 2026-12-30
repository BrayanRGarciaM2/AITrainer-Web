# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-22.md
@web @HU-22
Característica: HU-22 · Consultar el historial
  Como persona que entrena, quiero consultar sesiones anteriores y sus descansos para revisar qué hice y qué sesiones contaron para el ciclo.

  @E2E-22-F01 @pendiente
  Escenario: F01 · Mostrar la decisión dentro del detalle (RF-20).
    Dado Guardo una parcial de Superior A eligiendo mantener.
    Cuando Abro su ficha y después el detalle.
    Entonces Ambos indican que no avanzó y el detalle muestra fecha, rutina, duración y series realizadas.

  @E2E-22-F02 @pendiente
  Escenario: F02 · Mostrar descansos disponibles (RF-20).
    Dado Una sesión incluye un intervalo programado de 90 segundos terminado a los 50.
    Cuando Consulto los descansos del registro.
    Entonces Identifico la serie, objetivo 90, duración medida 50 y final anticipado.

  @E2E-22-F03 @pendiente
  Escenario: F03 · Diferenciar referencias externas (RF-05).
    Dado Existe un resumen importado y una sesión local con la misma fecha y rutina sin vínculo explícito.
    Cuando Consulto el historial.
    Entonces Ambos se conservan diferenciados y el resumen no muestra series ni descansos ficticios.

  @E2E-22-F04 @pendiente
  Escenario: F04 · Ordenar por realización y manejar un historial vacío (RF-05, RF-20).
    Dado No hay registros inicialmente.
    Cuando Abro el historial y después importo sesiones de distintas fechas en orden inverso.
    Entonces Primero se explica que no hay datos y luego aparecen por realización, usando la hora de fin solo cuando existe.

  @E2E-22-F05 @recorrido
  Escenario: F05 · Identificar la sesión elegida al abrir su detalle (RF-20).
    Dado El historial contiene Inferior B del 12 de mayo y otra sesión en una fecha distinta.
    Cuando Entro en Historial y abro Inferior B.
    Entonces El detalle coincide en fecha, rutina y estado con la fila elegida. Se presenta en modo de lectura.

  @E2E-22-N01 @pendiente
  Escenario: N01 · Proteger el historial frente a cambios (RNF-05).
    Dado Hay una sesión terminada.
    Cuando Abro el detalle, lo cierro y vuelvo a exportarla.
    Entonces No existe edición de resultados en la consulta y los datos e identidad coinciden con los originales.

  @E2E-22-N02 @pendiente
  Escenario: N02 · Tratar las notas importadas como texto (RNF-09).
    Dado Una sesión compatible contiene una nota con etiquetas de marcado.
    Cuando Abro su ficha.
    Entonces La nota se muestra como texto sin ejecutar contenido.

  @E2E-22-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para consultar el historial en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-22-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Historial → Inferior B» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-22-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Abrir el detalle de una sesión» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El detalle tiene un título accesible. Al cerrarlo con Escape o Volver, el foco regresa a la fila consultada. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
