# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-01.md
@web @HU-01
Característica: HU-01 · Consultar la próxima rutina
  Como persona que entrena, quiero saber qué rutina sigue y por qué para retomar el ciclo aunque hayan pasado varios días.

  @E2E-01-F01 @pendiente
  Escenario: F01 · Proponer el inicio del ciclo cuando falta historial (RF-02).
    Dado Un plan nuevo sin sesiones.
    Cuando Abro el inicio.
    Entonces Veo Superior A y la indicación de que todavía no hay sesiones previas.

  @E2E-01-F02 @pendiente
  Escenario: F02 · Explicar la recomendación y anticipar el ciclo (RF-02, RF-03).
    Dado Superior A completa guardada el 5 de enero.
    Cuando Vuelvo el 15 de enero.
    Entonces Veo el último registro con su fecha, el motivo de avance e Inferior A seguida de Superior B, Inferior B y Superior A.

  @E2E-01-F03 @pendiente
  Escenario: F03 · Recalcular al recuperar datos (RF-02).
    Dado Un respaldo con Inferior A completa y una sugerencia obsoleta.
    Cuando Lo restauro y vuelvo al inicio.
    Entonces La recomendación es Superior B aunque el archivo sugiera otro paso.

  @E2E-01-F04 @pendiente
  Escenario: F04 · Descartar registros ajenos al ciclo para el cálculo (RF-02, RF-05).
    Dado Una sesión válida de Superior A y otra posterior fuera del ciclo.
    Cuando Consulto el inicio.
    Entonces Sigue correspondiendo Inferior A y la sesión antigua se conserva en el historial.

  @E2E-01-F05 @recorrido
  Escenario: F05 · Identificar qué entrenar hoy (RF-03).
    Dado El último entrenamiento válido fue Inferior B y el ciclo vuelve a Superior A.
    Cuando Leo la pantalla Hoy sin abrir un menú.
    Entonces Veo Superior A, el motivo de la recomendación y las opciones de empezar o cambiar de rutina.

  @E2E-01-N01 @pendiente
  Escenario: N01 · Consultar la recomendación sin conexión (RNF-02).
    Dado El plan ya está disponible en el dispositivo.
    Cuando Desactivo la red y vuelvo a abrir el inicio.
    Entonces La rutina y la explicación coinciden con las obtenidas con conexión.

  @E2E-01-N02 @pendiente
  Escenario: N02 · Reproducir la decisión con datos de prueba (RNF-11).
    Dado Dos copias del mismo historial sintético en orden de importación inverso.
    Cuando Consulto ambas.
    Entonces La rutina coincide y los registros con solo fecha no adquieren horas inventadas.

  @E2E-01-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para consultar la próxima rutina en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-01-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Leer la recomendación» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 0 acciones y 0 niveles de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-01-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Leer la próxima rutina» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El nombre de la próxima rutina y la explicación se leen antes de la lista de ejercicios. El orden del ciclo se entiende sin las barras de color. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
