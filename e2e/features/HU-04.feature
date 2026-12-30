# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-04.md
@web @HU-04
Característica: HU-04 · Retomar un borrador
  Como persona que entrena, quiero reanudar la sesión después de cerrar la aplicación para continuar desde el ejercicio en que me quedé.

  @E2E-04-F01 @pendiente
  Escenario: F01 · Retomar el punto exacto (RF-07).
    Dado Registro 14 repeticiones en el segundo ejercicio y omito la serie siguiente.
    Cuando Vuelvo a abrir la aplicación y elijo continuar.
    Entonces Se conservan identidad, ejercicio activo, carga, repeticiones, notas y omisión.

  @E2E-04-F02 @pendiente
  Escenario: F02 · Distinguir pausa y vencimiento (RF-07).
    Dado Hay un descanso pausado con 40 segundos restantes.
    Cuando Cierro y vuelvo dos minutos después.
    Entonces El descanso sigue pausado en 40 segundos y solo continúa al reanudarlo.

  @E2E-04-F03 @pendiente
  Escenario: F03 · Restaurar desde una copia (RF-07).
    Dado Descargo un respaldo completo durante la sesión.
    Cuando Lo importo en un entorno vacío y continúo.
    Entonces El mismo borrador mantiene su versión de plan, resultados e inicio efectivo.

  @E2E-04-F04 @pendiente
  Escenario: F04 · Recuperar un resumen sin duplicados (RF-07).
    Dado El resumen estaba abierto sin guardar.
    Cuando Vuelvo a abrir la aplicación y continúo.
    Entonces Puedo revisar o volver a la sesión y aún no existe un entrenamiento terminado.

  @E2E-04-F05 @recorrido
  Escenario: F05 · Verificar qué borrador se va a continuar (RF-07).
    Dado Hay un borrador de Superior A en la segunda serie del press de pecho, con un registro guardado.
    Cuando Abro el borrador y pulso Continuar sesión.
    Entonces Antes de continuar veo la rutina, el ejercicio y la serie. Al volver a la sesión coinciden con la vista previa y permanece un único registro.

  @E2E-04-N01 @pendiente
  Escenario: N01 · Respetar los borradores antiguos (RNF-08).
    Dado Una copia compatible registra la apertura y carece de inicio efectivo.
    Cuando La recupero.
    Entonces La duración se calcula desde la apertura original.

  @E2E-04-N02 @pendiente
  Escenario: N02 · Proteger un borrador ante conflictos (RNF-05).
    Dado Un borrador local y otro incompatible en una copia.
    Cuando Intento restaurar la copia.
    Entonces Se explica el conflicto y al reabrir la aplicación sigue disponible el borrador original.

  @E2E-04-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para retomar un borrador en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-04-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Retomar un borrador → Continuar sesión» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-04-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Continuar una sesión pendiente» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces La acción de continuar precede a la de descartar. El lector de pantalla identifica la serie actual y el total previsto. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
