# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-18.md
@web @HU-18
Característica: HU-18 · Programar revisiones de progreso
  Como persona que entrena, quiero elegir cada cuántas sesiones revisar mi progreso para recibir recordatorios basados en los entrenamientos que cuentan.

  @E2E-18-F01 @pendiente
  Escenario: F01 · Ofrecer frecuencia inicial y opciones (RF-28).
    Dado Abro progreso por primera vez.
    Cuando Consulto la frecuencia y selecciono sucesivamente 12, 8 y 4.
    Entonces El valor inicial es 8 y la última selección persiste al volver.

  @E2E-18-F02 @pendiente
  Escenario: F02 · Avisar por sesiones y no por calendario (RF-28).
    Dado Elegí cuatro y tengo tres sesiones contabilizadas desde la revisión.
    Cuando Dejo pasar quince días, guardo una parcial sin avanzar y luego una que sí cuenta.
    Entonces El aviso permanece ausente hasta la cuarta contabilizada y entonces aparece.

  @E2E-18-F03 @pendiente
  Escenario: F03 · Comenzar un intervalo nuevo (RF-28).
    Dado El aviso ya está activo.
    Cuando Registro la revisión y vuelvo al inicio.
    Entonces El contador queda en cero y puedo seguir entrenando.

  @E2E-18-F04 @pendiente
  Escenario: F04 · Evitar avisos retroactivos (RF-28).
    Dado Mi última revisión es del 10 de enero y llevo tres de cuatro.
    Cuando Importo un entrenamiento realizado el 5 de enero.
    Entonces El contador sigue en tres y no aparece el aviso.

  @E2E-18-F05 @recorrido
  Escenario: F05 · Previsualizar la frecuencia antes de guardarla (RF-28).
    Dado Se han completado tres sesiones válidas desde la revisión y la frecuencia actual es ocho.
    Cuando Abro Programar revisiones, elijo cuatro y guardo.
    Entonces La vista confirma cuatro sesiones como frecuencia y queda una sesión válida para el siguiente aviso.

  @E2E-18-N01 @pendiente
  Escenario: N01 · Reproducir el cómputo con historial mixto (RNF-11).
    Dado Una copia de prueba contiene cuatro sesiones válidas posteriores, una caminata, un borrador y un duplicado.
    Cuando Restauro la copia dos veces con frecuencia cuatro.
    Entonces En ambas lecturas hay exactamente cuatro contabilizadas y un solo aviso.

  @E2E-18-N02 @pendiente
  Escenario: N02 · Comunicar el avance sin depender de una barra visual (RNF-04).
    Dado He completado tres de ocho sesiones.
    Cuando Consulto el inicio con lector de pantalla.
    Entonces Puedo identificar el número actual y el umbral de ocho.

  @E2E-18-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para programar revisiones de progreso en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-18-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu progreso» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Programar revisiones → 4 sesiones → Guardar frecuencia» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 3 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-18-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Programar revisión cada cuatro sesiones» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Los valores se leen con la unidad sesiones. La frecuencia elegida y las sesiones restantes están disponibles en texto. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
