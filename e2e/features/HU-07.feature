# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-07.md
@web @HU-07
Característica: HU-07 · Ajustar el sonido y la pantalla
  Como persona que entrena, quiero controlar el sonido y la pantalla encendida para seguir los avisos sin desbloquear continuamente el dispositivo.

  @E2E-07-F01 @pendiente
  Escenario: F01 · Activar o silenciar los avisos (RF-32).
    Dado El dispositivo permite sonido y el volumen es audible.
    Cuando Completo una cuenta con sonido activado y otra desactivado.
    Entonces Solo la primera genera aviso sonoro y ambas muestran el final.

  @E2E-07-F02 @pendiente
  Escenario: F02 · Solicitar mantener la pantalla encendida (RF-32).
    Dado El dispositivo admite la función.
    Cuando La activo durante una sesión y luego la desactivo.
    Entonces Se solicita mantener la pantalla activa y se libera la solicitud al apagar la opción.

  @E2E-07-F03 @pendiente
  Escenario: F03 · Recordar preferencias (RF-32).
    Dado Activo sonido y desactivo pantalla encendida.
    Cuando Cierro y abro la aplicación.
    Entonces Ambos controles conservan la elección sin dar por concedidos permisos nuevos.

  @E2E-07-F04 @recorrido
  Escenario: F04 · Confirmar que el sonido quedó desactivado (RF-32).
    Dado Los avisos están activos y mantener la pantalla encendida está desactivado.
    Cuando Abro Sonido y pantalla, desactivo Aviso sonoro y guardo.
    Entonces Veo la confirmación y al volver encuentro solo el aviso desactivado. El fin de la cuenta se sigue mostrando en pantalla.

  @E2E-07-N01 @pendiente
  Escenario: N01 · Mantener operativo el registro con funciones restringidas (RNF-03).
    Dado Un dispositivo rechaza mantener la pantalla encendida y silencia el audio.
    Cuando Registro una serie y guardo.
    Entonces El resultado figura en el historial y el temporizador tiene indicación visual.

  @E2E-07-N02 @pendiente
  Escenario: N02 · Exponer el estado de cada ajuste (RNF-04).
    Dado Navego con teclado y lector de pantalla.
    Cuando Cambio cada ajuste.
    Entonces Se anuncian su nombre y estado y el foco sigue visible.

  @E2E-07-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para ajustar el sonido y la pantalla en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-07-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F04 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Sonido y pantalla → Aviso sonoro → Guardar preferencias» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F04 con un máximo de 3 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-07-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Silenciar el aviso» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Cada interruptor anuncia nombre y estado de manera independiente. El mensaje de confirmación es perceptible sin mover el foco. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
