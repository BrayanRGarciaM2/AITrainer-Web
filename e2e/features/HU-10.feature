# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-10.md
@web @HU-10
Característica: HU-10 · Registrar una serie
  Como persona que entrena, quiero anotar la carga y el resultado real de cada serie para conservar un registro fiel de mi esfuerzo.

  @E2E-10-F01 @pendiente
  Escenario: F01 · Aceptar repeticiones reales fuera del objetivo (RF-10, RF-12).
    Dado La meta es de 8 a 12 repeticiones.
    Cuando Registro 14, dos repeticiones en reserva y una nota.
    Entonces Se conservan 14, RIR 2 y la nota y se inicia el descanso de esa serie.

  @E2E-10-F02 @pendiente
  Escenario: F02 · Registrar ejercicios por tiempo (RF-10, RF-11).
    Dado Una plancha lateral de peso corporal.
    Cuando Registro 25 segundos del lado izquierdo.
    Entonces Se conservan 25 segundos, lado izquierdo y cero kg externos sin solicitar RIR.

  @E2E-10-F03 @pendiente
  Escenario: F03 · Validar resultados y cargas (RF-10, RF-11).
    Dado Una serie pendiente.
    Cuando Intento registrar cero repeticiones, una cantidad vacía o peso negativo.
    Entonces Se identifica el campo incorrecto y el avance y los descansos permanecen iguales.

  @E2E-10-F04 @pendiente
  Escenario: F04 · Distinguir registros por lado (RF-10, RF-11).
    Dado Dos series por lado.
    Cuando Registro 10 a la izquierda y 11 a la derecha en la primera serie.
    Entonces Hay dos de cuatro registros y cada valor queda en su lado.

  @E2E-10-F05 @pendiente
  Escenario: F05 · Permitir campos opcionales (RF-10).
    Dado Una serie de repeticiones válida.
    Cuando La registro sin nota ni RIR.
    Entonces Se guarda sin asignar un valor de esfuerzo inexistente.

  @E2E-10-F06 @recorrido
  Escenario: F06 · Confirmar valores precargados sin abrir opciones (RF-10).
    Dado La segunda serie tiene 8 kg por mancuerna, 10 repeticiones propuestas y 120 segundos de descanso.
    Cuando Abro Registrar serie y confirmo los valores visibles sin desplegar las opciones.
    Entonces Se registra una sola serie con esos valores. La cuenta inicia en 02:00 y el descanso identifica el ejercicio correspondiente.

  @E2E-10-N01 @pendiente
  Escenario: N01 · Conservar el significado de la carga (RNF-10).
    Dado El plan contiene peso total, por mancuerna, una mancuerna y peso corporal.
    Cuando Registro y exporto un ejemplo de cada tipo.
    Entonces La vista y la copia distinguen los cuatro tipos y no multiplican ni dividen los kg introducidos.

  @E2E-10-N02 @pendiente
  Escenario: N02 · Evitar la doble contabilización (RNF-05).
    Dado Una sola serie válida pendiente.
    Cuando Confirmo dos veces seguidas y vuelvo a abrir la aplicación.
    Entonces Permanece un resultado para esa serie y no aparecen dos intervalos por la misma confirmación.

  @E2E-10-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para registrar una serie en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-10-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Guía del ejercicio» con los datos de F06 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Registrar serie → Guardar e iniciar descanso» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F06 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-10-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Confirmar una serie con valores de ejemplo» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Peso y repeticiones tienen etiquetas y unidades. Con cero repeticiones, el campo recibe foco y el error se anuncia sin borrar el peso. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
