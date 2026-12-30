# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-03.md
@web @HU-03
Característica: HU-03 · Elegir otra rutina
  Como persona que entrena, quiero elegir una rutina distinta de la sugerida para adaptar la sesión de hoy sin perder la continuidad.

  @E2E-03-F01 @pendiente
  Escenario: F01 · Permitir una elección distinta (RF-04).
    Dado Se sugiere Superior A.
    Cuando Selecciono Inferior B e inicio.
    Entonces El título y los ejercicios corresponden a Inferior B.

  @E2E-03-F02 @pendiente
  Escenario: F02 · Recuperar la recomendación antes de iniciar (RF-04).
    Dado He escogido Inferior B en lugar de Superior A.
    Cuando Vuelvo a la sugerencia.
    Entonces Veo Superior A y no se ha creado ninguna sesión.

  @E2E-03-F03 @pendiente
  Escenario: F03 · Avanzar desde lo efectivamente realizado (RF-04).
    Dado Se recomendaba Superior A.
    Cuando Elijo y guardo Superior B completa.
    Entonces El inicio propone Inferior B.

  @E2E-03-F04 @pendiente
  Escenario: F04 · Respetar el avance de una parcial manual (RF-04).
    Dado Elijo Superior B sin completar todas las series.
    Cuando Guardo con la decisión de mantener.
    Entonces Superior B queda como siguiente y conserva los resultados parciales.

  @E2E-03-F05 @recorrido
  Escenario: F05 · Distinguir la rutina elegida de la recomendada (RF-04).
    Dado La sugerencia es Superior A.
    Cuando Abro Cambiar, selecciono Inferior A y confirmo su uso.
    Entonces Hoy muestra Inferior A y sus ejercicios. La sugerencia original sigue siendo recuperable hasta que inicie la sesión.

  @E2E-03-N01 @pendiente
  Escenario: N01 · Elegir solo con teclado (RNF-04).
    Dado El selector está cerrado.
    Cuando Lo abro, cambio de rutina y confirmo usando el teclado.
    Entonces El foco se ve en cada paso y la sesión corresponde a la opción confirmada.

  @E2E-03-N02 @pendiente
  Escenario: N02 · Diferenciar sugerencia y elección sin depender del color (RNF-10).
    Dado La opción manual difiere de la sugerencia.
    Cuando Reviso la selección antes de iniciar.
    Entonces Un texto identifica la rutina elegida y la acción para recuperar la recomendación.

  @E2E-03-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para elegir otra rutina en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-03-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Cambiar → Inferior A → Usar Inferior A» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 3 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-03-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Sustituir la recomendación» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces La opción seleccionada se anuncia como tal y la acción de confirmar incluye el nombre de la rutina elegida. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
