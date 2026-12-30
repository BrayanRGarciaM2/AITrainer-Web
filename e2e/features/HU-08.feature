# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-08.md
@web @HU-08
Característica: HU-08 · Seguir la guía de ejercicios
  Como persona que entrena, quiero recorrer los ejercicios y ver las series pendientes para saber dónde voy dentro de la sesión.

  @E2E-08-F01 @pendiente
  Escenario: F01 · Ubicar el ejercicio en la rutina (RF-08).
    Dado Una sesión con cuatro ejercicios.
    Cuando Avanzo al segundo.
    Entonces Veo su nombre, posición 2 de 4, objetivos y series previstas.

  @E2E-08-F02 @pendiente
  Escenario: F02 · Navegar conservando los resultados (RF-08).
    Dado Registro una de doce series previstas.
    Cuando Avanzo, salto al cuarto ejercicio y vuelvo al primero.
    Entonces Veo la serie registrada y el avance sigue en 1 de 12.

  @E2E-08-F03 @pendiente
  Escenario: F03 · Distinguir lados y omisiones (RF-08).
    Dado Un ejercicio prevé dos series por lado.
    Cuando Completo un lado y omito el otro del primer par.
    Entonces Veo dos series por lado, cuatro registros previstos y solo uno realizado.

  @E2E-08-F04 @pendiente
  Escenario: F04 · Permitir consultas durante la sesión (RF-08).
    Dado Hay una serie con nota.
    Cuando Consulto la técnica, paso al resumen y regreso.
    Entonces La nota y el ejercicio activo se conservan sin guardar la sesión.

  @E2E-08-F05 @recorrido
  Escenario: F05 · Retomar el registro desde la navegación principal (RF-08).
    Dado Una sesión de Superior A está en la segunda serie del press de pecho.
    Cuando Entro en Sesión desde Hoy.
    Entonces Veo el ejercicio, la serie, la carga con su unidad, el objetivo y el descanso antes de registrar. Puedo consultar técnica y músculos desde ahí.

  @E2E-08-N01 @pendiente
  Escenario: N01 · Permitir la navegación con los controles disponibles (RNF-03).
    Dado La misma rutina está disponible en el dispositivo de prueba.
    Cuando Recorro los ejercicios con cada método de entrada disponible, como toque, teclado o puntero.
    Entonces Puedo acceder a cada ejercicio y a su progreso sin depender de pasar el puntero.

  @E2E-08-N02 @pendiente
  Escenario: N02 · Identificar el ejercicio actual con teclado (RNF-04).
    Dado La lista contiene varios ejercicios.
    Cuando Selecciono otro con el teclado.
    Entonces El foco es visible y se identifica el elemento activo también sin color.

  @E2E-08-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para seguir la guía de ejercicios en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-08-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Sesión» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 1 acción y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-08-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Abrir el ejercicio de la sesión» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El título del ejercicio y la posición de la serie se anuncian antes de los controles. Registrar serie precede a las consultas secundarias. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
