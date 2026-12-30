# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-15.md
@web @HU-15
Característica: HU-15 · Guardar el entrenamiento
  Como persona que entrena, quiero guardar un entrenamiento completo o parcial para conservar los resultados y dar continuidad al ciclo.

  @E2E-15-F01 @pendiente
  Escenario: F01 · Rechazar sesiones vacías (RF-19).
    Dado Todas las series están pendientes u omitidas.
    Cuando Intento finalizar.
    Entonces Se solicita al menos una serie realizada, no se crea historial ni avanza el ciclo.

  @E2E-15-F02 @pendiente
  Escenario: F02 · Validar la fecha antes de guardar (RF-19).
    Dado Hay una serie realizada.
    Cuando Confirmo sin fecha o con una fecha imposible.
    Entonces El resumen sigue disponible para corregir y no se guarda la sesión.

  @E2E-15-F03 @pendiente
  Escenario: F03 · Guardar una sesión completa (RF-19).
    Dado Completo todos los registros de Superior A.
    Cuando Reviso fecha y resumen y confirmo.
    Entonces Hay un registro con el identificador de la sesión, desaparece el borrador y sigue Inferior A.

  @E2E-15-F04 @pendiente
  Escenario: F04 · Aplicar la decisión parcial (RF-19).
    Dado Una sesión parcial tiene al menos un resultado.
    Cuando Elijo mantener y guardo.
    Entonces La sesión conserva resultados y decisión y se vuelve a proponer la rutina.

  @E2E-15-F05 @recorrido
  Escenario: F05 · Revisar el cierre antes de guardar (RF-19).
    Dado El resumen de Superior A tiene 12 de 12 registros válidos y una fecha confirmada.
    Cuando Confirmo el resumen y guardo el entrenamiento.
    Entonces La confirmación anticipa Inferior A. El resultado distingue el guardado local del estado de cualquier copia adicional y el historial contiene una sola sesión.

  @E2E-15-N01 @pendiente
  Escenario: N01 · Proteger el cierre ante un fallo de almacenamiento (RNF-05).
    Dado El dispositivo rechaza la escritura.
    Cuando Confirmo el guardado.
    Entonces No hay confirmación de éxito, sigue disponible la sesión para reintentar o exportar y el historial previo queda intacto.

  @E2E-15-N02 @pendiente
  Escenario: N02 · Evitar duplicados por doble confirmación (RNF-05).
    Dado Tengo un resumen válido.
    Cuando Confirmo dos veces y vuelvo a abrir el historial.
    Entonces Existe un único entrenamiento con la misma identidad y el ciclo solo avanzó un paso.

  @E2E-15-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para guardar el entrenamiento en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-15-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Resumen y fecha» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Confirmar resumen → Guardar entrenamiento» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-15-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Guardar una sesión completa revisada» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El mensaje de cierre anuncia el resultado del guardado y la siguiente rutina. No depende de una marca de color. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
