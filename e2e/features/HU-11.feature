# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-11.md
@web @HU-11
Característica: HU-11 · Editar u omitir una serie
  Como persona que entrena, quiero corregir u omitir una serie del borrador para distinguir lo realizado de lo que dejé pendiente.

  @E2E-11-F01 @pendiente
  Escenario: F01 · Corregir la serie sin duplicarla (RF-13).
    Dado Una serie registra diez repeticiones.
    Cuando La edito y confirmo trece.
    Entonces Aparece un único resultado de trece y el total de realizadas no aumenta.

  @E2E-11-F02 @pendiente
  Escenario: F02 · Conservar la omisión explícita (RF-13).
    Dado Una serie prevista sin realizar.
    Cuando La marco como omitida y guardo otra realizada.
    Entonces La omitida se distingue en la copia de la sesión y carece de resultado numérico.

  @E2E-11-F03 @pendiente
  Escenario: F03 · Cambiar de opinión antes del cierre (RF-13).
    Dado Una serie omitida en el borrador.
    Cuando La edito y registro un resultado válido.
    Entonces Deja de aparecer como omitida y cuenta una sola vez.

  @E2E-11-F04 @pendiente
  Escenario: F04 · Proteger sesiones cerradas (RF-13).
    Dado Una sesión ya guardada.
    Cuando La consulto desde el historial.
    Entonces No puedo reescribir ni omitir series terminadas.

  @E2E-11-F05 @recorrido
  Escenario: F05 · Comprobar qué serie se omite (RF-13).
    Dado La primera serie está realizada y la segunda está pendiente y seleccionada para editar.
    Cuando Entro en Editar u omitir y omito la segunda serie.
    Entonces Solo la segunda figura como omitida. La primera conserva su resultado y no se crea un descanso nuevo.

  @E2E-11-N01 @pendiente
  Escenario: N01 · Mantener la edición al reanudar (RNF-05).
    Dado Corrijo la primera serie y omito la segunda.
    Cuando Vuelvo a abrir la aplicación y continúo el borrador.
    Entonces Se conserva el nuevo valor y el estado de la segunda serie.

  @E2E-11-N02 @pendiente
  Escenario: N02 · Evitar confundir estados (RNF-10).
    Dado Hay una serie pendiente, una realizada y una omitida.
    Cuando Reviso el ejercicio sin depender del color.
    Entonces Cada estado puede identificarse y solo la realizada aumenta el progreso.

  @E2E-11-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para editar u omitir una serie en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-11-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Guía del ejercicio» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Editar u omitir → Omitir esta serie» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-11-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Marcar una serie como omitida» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Cada opción anuncia número de serie y estado. El nombre de la acción para omitir se distingue del de guardar cambios. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
