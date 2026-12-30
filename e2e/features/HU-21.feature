# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-21.md
@web @HU-21
Característica: HU-21 · Registrar un descanso o caminata
  Como persona que entrena, quiero registrar una caminata o un día de descanso para llevar el control de otras actividades sin avanzar en la rutina de fuerza.

  @E2E-21-F01 @pendiente
  Escenario: F01 · Registrar una caminata con duración (RF-31).
    Dado Elijo caminata para el 5 de enero.
    Cuando Indico 23 minutos, añado una nota y guardo.
    Entonces El diario conserva tipo, fecha, 23 minutos y nota.

  @E2E-21-F02 @pendiente
  Escenario: F02 · Aceptar un día de descanso sin minutos (RF-31).
    Dado Elijo descanso y una fecha válida.
    Cuando Guardo sin duración ni nota.
    Entonces Se muestra un descanso con duración sin registrar.

  @E2E-21-F03 @pendiente
  Escenario: F03 · Aislar el contador de fuerza (RF-31).
    Dado Tengo tres de cuatro sesiones y sigue Inferior A.
    Cuando Registro una caminata y un descanso.
    Entonces No se añade ninguna sesión de fuerza, sigue Inferior A y el contador permanece en tres.

  @E2E-21-F04 @pendiente
  Escenario: F04 · Rechazar una fecha inválida (RF-31).
    Dado No he indicado una fecha válida.
    Cuando Intento guardar.
    Entonces Se solicita corregirla y el diario conserva el número de actividades anterior.

  @E2E-21-F05 @recorrido
  Escenario: F05 · Cambiar de caminata a descanso sin guardar minutos (RF-31).
    Dado La actividad propuesta es una caminata con fecha válida y el campo de duración visible.
    Cuando Abro la actividad, elijo Descanso y guardo.
    Entonces El campo de duración desaparece y queda un descanso fechado sin minutos de caminata. El ciclo de fuerza se mantiene.

  @E2E-21-N01 @pendiente
  Escenario: N01 · Recuperar las actividades sin duplicarlas (RNF-05).
    Dado Guardo una caminata y un descanso.
    Cuando Restauro dos veces el mismo respaldo.
    Entonces Hay una sola copia de cada actividad y se conserva la duración omitida.

  @E2E-21-N02 @pendiente
  Escenario: N02 · Mantener las notas de actividad en local (RNF-06).
    Dado Introduzco una nota de prueba sin solicitar una exportación.
    Cuando Guardo y vuelvo a abrir el diario.
    Entonces La nota se recupera sin enviarse a un servicio externo.

  @E2E-21-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para registrar un descanso o caminata en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-21-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu progreso» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Descanso o caminata → Descanso → Guardar actividad» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 3 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-21-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Registrar un día de descanso» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Al cambiar a descanso, la duración sale del orden de foco y se anuncia la opción elegida. Guardar permanece accesible. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
