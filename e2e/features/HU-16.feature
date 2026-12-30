# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-16.md
@web @HU-16
Característica: HU-16 · Revisar el resumen y la fecha
  Como persona que entrena, quiero revisar el resumen y la fecha antes de guardar para corregir cualquier error a tiempo.

  @E2E-16-F01 @pendiente
  Escenario: F01 · Resumir solo lo realizado (RF-18).
    Dado Registro una serie de 14 repeticiones y omito la siguiente.
    Cuando Abro el resumen.
    Entonces Veo rutina, duración, ejercicio, carga, 14 repeticiones y una realizada, con las omisiones diferenciadas.

  @E2E-16-F02 @pendiente
  Escenario: F02 · Conservar la fecha real (RF-18).
    Dado Entrené ayer y termino el registro hoy.
    Cuando Cambio la fecha en el resumen y guardo.
    Entonces La sesión aparece ordenada por la fecha elegida y no por la de creación.

  @E2E-16-F03 @pendiente
  Escenario: F03 · Permitir una corrección antes de confirmar (RF-18).
    Dado Hay series sin completar.
    Cuando Acepto revisar, regreso al borrador y completo otra.
    Entonces No había avanzado el ciclo y el nuevo resumen incluye ambas series sin duplicarlas.

  @E2E-16-F04 @recorrido
  Escenario: F04 · Encontrar la fecha y los totales antes de confirmar (RF-18).
    Dado La sesión contiene cuatro ejercicios terminados, doce registros válidos y una fecha de realización.
    Cuando Abro Revisar sesión.
    Entonces Veo juntos fecha, ejercicios, registros y tiempo. Puedo corregir la fecha o volver al ejercicio sin que consultar guarde la sesión.

  @E2E-16-N01 @pendiente
  Escenario: N01 · Presentar unidades y lateralidad (RNF-10).
    Dado Hay una serie unilateral de tiempo y otra con peso por mancuerna.
    Cuando Reviso los resultados.
    Entonces Veo lado, segundos y kg por mancuerna junto a los valores correspondientes.

  @E2E-16-N02 @pendiente
  Escenario: N02 · Facilitar corrección por teclado (RNF-04).
    Dado Tengo una fecha inválida en el resumen.
    Cuando Intento guardar usando el teclado.
    Entonces El error se asocia a la fecha y puedo corregirla o volver al borrador con el foco visible.

  @E2E-16-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para revisar el resumen y la fecha en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-16-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Guía del ejercicio» con los datos de F04 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Revisar sesión» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F04 con un máximo de 1 acción y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-16-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Revisar resultados y fecha» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El campo de fecha tiene nombre y formato identificables. El lector de pantalla asocia cada cifra con su unidad o categoría. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
