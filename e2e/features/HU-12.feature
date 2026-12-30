# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-12.md
@web @HU-12
Característica: HU-12 · Controlar el descanso entre series
  Como persona que entrena, quiero controlar el descanso entre series para ajustar la cuenta atrás y consultar después el tiempo medido.

  @E2E-12-F01 @pendiente
  Escenario: F01 · Iniciar el descanso asociado a la serie (RF-15).
    Dado La serie indica 90 segundos.
    Cuando Confirmo el resultado.
    Entonces Comienza una cuenta de 01:30 vinculada al registro correcto.

  @E2E-12-F02 @pendiente
  Escenario: F02 · Pausar, ampliar y continuar (RF-15).
    Dado Un descanso de 120 segundos lleva 10 activos.
    Cuando Pauso 8 segundos, añado 15 y reanudo durante 5.
    Entonces Quedan 120 segundos y el objetivo es 135, con 15 activos y 8 en pausa.

  @E2E-12-F03 @pendiente
  Escenario: F03 · Reiniciar y terminar antes (RF-15, RF-16).
    Dado El descanso inicial de 120 segundos se amplió a 135.
    Cuando Reinicio y finalizo manualmente tras 6 segundos.
    Entonces El intervalo anterior cierra por reinicio y el siguiente tiene objetivo 120, seis segundos activos y cierre anticipado.

  @E2E-12-F04 @pendiente
  Escenario: F04 · Registrar lo medido (RF-16).
    Dado Una sesión con un descanso ya cerrado.
    Cuando Guardo y exporto.
    Entonces Veo serie asociada cuando existe, tiempos inicial y final, duración inicial, objetivo ajustado, actividad, pausa y motivo.

  @E2E-12-F05 @pendiente
  Escenario: F05 · Excluir los calentamientos (RF-17).
    Dado Termino un calentamiento y guardo una sesión con una sola serie.
    Cuando Reviso los intervalos.
    Entonces No se atribuye al calentamiento ningún descanso entre series.

  @E2E-12-F06 @recorrido
  Escenario: F06 · Ver el efecto de ampliar el descanso (RF-15).
    Dado Quedan 90 segundos de un descanso de 120 segundos y el tiempo de prueba está congelado.
    Cuando Pulso una vez +15 s.
    Entonces La cuenta indica 01:45 restantes de 02:15 y sigue asociada a la misma serie sin reiniciar el intervalo.

  @E2E-12-N01 @pendiente
  Escenario: N01 · Medir el vencimiento tras inactividad (RNF-11, RF-17).
    Dado Inicio una cuenta de 90 segundos.
    Cuando La vista permanece inactiva diez minutos y regreso.
    Entonces El intervalo termina a los 90 segundos, sin añadir los 510 restantes.

  @E2E-12-N02 @pendiente
  Escenario: N02 · Respetar temporizadores antiguos (RNF-08).
    Dado Un borrador antiguo solo conserva una cuenta sin mediciones.
    Cuando Lo retomo y espero el vencimiento.
    Entonces No se genera un intervalo histórico inventado.

  @E2E-12-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para controlar el descanso entre series en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-12-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Descanso entre series» con los datos de F06 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «+15 s» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F06 con un máximo de 1 acción y 0 niveles de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-12-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Añadir 15 segundos al descanso activo» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El control comunica que añade segundos y se anuncia el incremento una sola vez, sin desplazar el foco ni leer cada segundo. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
