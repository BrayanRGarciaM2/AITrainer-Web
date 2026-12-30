# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-19.md
@web @HU-19
Característica: HU-19 · Registrar una revisión de progreso
  Como persona que entrena, quiero registrar medidas y sensaciones desde el punto de partida para tener una referencia para revisiones futuras.

  @E2E-19-F01 @pendiente
  Escenario: F01 · Permitir una referencia opcional (RF-28, RF-29).
    Dado No hay revisiones.
    Cuando Inicio una rutina sin completar el formulario.
    Entonces Puedo entrenar y la referencia sigue disponible.

  @E2E-19-F02 @pendiente
  Escenario: F02 · Registrar una revisión completa (RF-29).
    Dado Elijo una fecha válida.
    Cuando Guardo 75 kg, 83 cm, energía 4 de 5 y una nota.
    Entonces La revisión muestra la fecha elegida y los cuatro datos sin cambiar rutina ni cargas.

  @E2E-19-F03 @pendiente
  Escenario: F03 · Aceptar datos parciales (RF-29).
    Dado Ya existe una revisión con medidas.
    Cuando Guardo otra solo con una nota.
    Entonces La nueva revisión no rellena peso, cintura ni energía con ceros o valores anteriores.

  @E2E-19-F04 @pendiente
  Escenario: F04 · Rechazar revisiones sin información útil (RF-29).
    Dado El formulario está vacío o contiene energía fuera de 1 a 5.
    Cuando Intento guardar.
    Entonces No se crea una revisión ni se reinicia el contador y se explica el error.

  @E2E-19-F05 @recorrido
  Escenario: F05 · Registrar solo la energía del día (RF-29).
    Dado La fecha es válida y los campos opcionales de la revisión están vacíos.
    Cuando Abro Registrar revisión, elijo energía 4 y guardo.
    Entonces La revisión contiene la fecha y energía 4 de 5. Peso y cintura permanecen sin dato y no se copian valores de la referencia anterior.

  @E2E-19-N01 @pendiente
  Escenario: N01 · Restringir las medidas al dispositivo (RNF-06).
    Dado Uso valores sintéticos con la red monitorizada.
    Cuando Registro y consulto una revisión sin exportarla.
    Entonces No se transmite ninguna medida, nota o energía a servicios externos.

  @E2E-19-N02 @pendiente
  Escenario: N02 · Identificar campos, unidades y errores (RNF-04).
    Dado Uso solo teclado y lector de pantalla.
    Cuando Introduzco una medida inválida y corrijo el formulario.
    Entonces Se anuncia el campo, su unidad y el error y puedo guardar sin perder los demás valores.

  @E2E-19-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para registrar una revisión de progreso en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-19-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu progreso» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Registrar revisión → 4 → Guardar revisión» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 3 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-19-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Registrar una revisión con energía» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces La escala indica los dos extremos y anuncia la puntuación seleccionada sobre cinco. El valor se puede elegir por teclado. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
