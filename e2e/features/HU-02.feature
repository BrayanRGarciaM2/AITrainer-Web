# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-02.md
@web @HU-02
Característica: HU-02 · Iniciar una rutina
  Como persona que entrena, quiero abrir una rutina con todos sus ejercicios cargados para empezar a entrenar sin preparar cada serie a mano.

  @E2E-02-F01 @pendiente
  Escenario: F01 · Cargar la rutina completa en una sola acción (RF-01).
    Dado Superior A con cuatro ejercicios y doce registros previstos.
    Cuando Inicio la rutina.
    Entonces Veo cuatro ejercicios en orden y doce registros con objetivos, cargas, unidades y descansos del plan.

  @E2E-02-F02 @pendiente
  Escenario: F02 · Distinguir plantilla y entrenamiento (RF-06).
    Dado Una sesión terminada de Superior A.
    Cuando Inicio y guardo otra Superior A con idénticos resultados.
    Entonces Las dos tienen identificadores diferentes y conservan la referencia a la misma plantilla.

  @E2E-02-F03 @pendiente
  Escenario: F03 · Fijar el plan de la sesión (RF-06).
    Dado Un borrador creado con la versión A.
    Cuando Actualizo el plan a B y retomo.
    Entonces El borrador conserva los ejercicios, la técnica y las referencias de A.

  @E2E-02-F04 @pendiente
  Escenario: F04 · Rechazar una rutina incompleta (RF-01).
    Dado Un plan con una rutina sin ejercicios.
    Cuando Intento usarla.
    Entonces Se explica qué falta y no aparece un borrador vacío.

  @E2E-02-F05 @recorrido
  Escenario: F05 · Elegir cómo preparar la sesión (RF-06).
    Dado Hay una rutina recomendada válida y ningún borrador pendiente.
    Cuando Pulso Empezar rutina.
    Entonces La preparación identifica la rutina y ofrece calentamiento guiado, temporizador y acceso al primer ejercicio si ya calenté. Ningún reloj de calentamiento empieza por sí solo.

  @E2E-02-N01 @pendiente
  Escenario: N01 · Iniciar sin instalar herramientas de desarrollo (RNF-01).
    Dado La aplicación y el plan están disponibles en un dispositivo compatible.
    Cuando Inicio la primera sesión sin instalar paquetes ni iniciar sesión en servicios externos.
    Entonces Puedo recorrer la rutina completa.

  @E2E-02-N02 @pendiente
  Escenario: N02 · Advertir de un borrador sin guardar (RNF-05).
    Dado El dispositivo no tiene espacio disponible.
    Cuando Inicio la rutina.
    Entonces Se indica el fallo y al volver al inicio no se anuncia una copia persistida inexistente.

  @E2E-02-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para iniciar una rutina en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-02-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Empezar rutina» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 1 acción y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-02-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Abrir la preparación de la rutina recomendada» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Las tres opciones tienen nombres distintos y reciben foco antes de los ajustes secundarios. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
