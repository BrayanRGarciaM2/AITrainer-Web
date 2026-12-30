# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-13.md
@web @HU-13
Característica: HU-13 · Consultar el tiempo total
  Como persona que entrena, quiero ver cuánto tiempo llevo entrenando para organizar la sesión alrededor de una hora.

  @E2E-13-F01 @pendiente
  Escenario: F01 · Contar desde el inicio vigente (RF-14).
    Dado Abro la sesión a las 18:00 sin reinicios.
    Cuando Consulto a las 18:15 tras dos minutos de descanso.
    Entonces El reloj muestra 15 minutos incluidos los descansos.

  @E2E-13-F02 @pendiente
  Escenario: F02 · Avisar a los sesenta minutos (RF-14).
    Dado Han transcurrido 59 minutos y 59 segundos.
    Cuando Transcurre un segundo.
    Entonces El aviso aparece por primera vez y puedo registrar otra serie.

  @E2E-13-F03 @pendiente
  Escenario: F03 · Detener la duración al finalizar (RF-14).
    Dado Reviso el resumen en el minuto 61.
    Cuando Espero dos minutos antes de guardar.
    Entonces El resumen y la sesión guardada siguen indicando 61 minutos.

  @E2E-13-F04 @recorrido
  Escenario: F04 · Consultar la duración sin interrumpir el registro (RF-14).
    Dado Han transcurrido 18 minutos y 24 segundos de sesión y quedan 40 segundos de descanso.
    Cuando Abro Tiempo de sesión con el instante de prueba fijo.
    Entonces Leo 18:24 como tiempo total y encuentro cómo volver al ejercicio sin reiniciar el descanso.

  @E2E-13-N01 @pendiente
  Escenario: N01 · Recuperar el tiempo real al volver (RNF-11).
    Dado El reloj lleva 55 minutos.
    Cuando Dejo la vista inactiva diez minutos y regreso.
    Entonces Se muestran 65 minutos y el aviso correspondiente.

  @E2E-13-N02 @pendiente
  Escenario: N02 · Distinguir la duración del descanso (RNF-10).
    Dado La duración es 10 minutos y quedan 30 segundos de descanso.
    Cuando Consulto ambos contadores.
    Entonces Cada contador tiene una etiqueta inequívoca y terminar el descanso no reinicia el total.

  @E2E-13-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para consultar el tiempo total en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-13-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Guía del ejercicio» con los datos de F04 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Tiempo de sesión» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F04 con un máximo de 1 acción y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-13-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Consultar el tiempo total» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El indicador del total y la acción de reinicio usan nombres distintos. El aviso de una hora no captura el foco de un campo en edición. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
