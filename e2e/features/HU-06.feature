# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-06.md
@web @HU-06
Característica: HU-06 · Temporizar el calentamiento
  Como persona que entrena, quiero temporizar el calentamiento o indicar que ya lo hice para pasar a las series de fuerza cuando esté listo.

  @E2E-06-F01 @pendiente
  Escenario: F01 · Ofrecer las dos duraciones previstas (RF-14).
    Dado Abro dos sesiones de prueba.
    Cuando Elijo seis minutos en una y ocho en otra.
    Entonces Las cuentas parten de 06:00 y 08:00 y a los diez segundos indican 05:50 y 07:50.

  @E2E-06-F02 @pendiente
  Escenario: F02 · Permitir que el usuario ya haya calentado (RF-14).
    Dado No hay cuenta activa.
    Cuando Indico que ya calenté.
    Entonces Puedo comenzar la fuerza sin esperar un temporizador.

  @E2E-06-F03 @pendiente
  Escenario: F03 · Cerrar la cuenta sin alterar la fuerza (RF-14).
    Dado Hay un calentamiento en curso.
    Cuando Espero su vencimiento o lo termino antes.
    Entonces La cuenta concluye y el primer ejercicio queda disponible con cero series realizadas.

  @E2E-06-F04 @pendiente
  Escenario: F04 · Separar los intervalos de descanso (RF-14).
    Dado Completo el calentamiento y una serie.
    Cuando Guardo y reviso el historial.
    Entonces Solo hay un intervalo de descanso, asociado a la serie.

  @E2E-06-F05 @recorrido
  Escenario: F05 · Iniciar el calentamiento con la duración visible (RF-14).
    Dado En la preparación están elegidos seis minutos y el reloj de prueba está detenido.
    Cuando Abro Solo temporizador e inicio la cuenta. Avanzo un segundo en el reloj de prueba.
    Entonces La cuenta pasa de 06:00 a 05:59 e indica que corresponde al calentamiento. Ningún intervalo se añade al descanso entre series.

  @E2E-06-N01 @pendiente
  Escenario: N01 · Identificar el tipo de reloj (RNF-10).
    Dado Están visibles la duración total y la cuenta de calentamiento.
    Cuando Reviso ambas indicaciones.
    Entonces Los textos diferencian tiempo transcurrido y calentamiento restante.

  @E2E-06-N02 @pendiente
  Escenario: N02 · Mantener la cuenta sin red (RNF-02).
    Dado Inicio seis minutos con la red desactivada.
    Cuando Transcurre un minuto.
    Entonces Quedan cinco minutos y puedo terminar antes.

  @E2E-06-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para temporizar el calentamiento en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-06-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Preparar sesión» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Solo temporizador → Iniciar cuenta» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-06-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Iniciar la cuenta de seis minutos» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces La duración elegida y el estado de la cuenta tienen etiquetas. Al terminar se informa sin depender del sonido ni anunciar cada segundo. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
