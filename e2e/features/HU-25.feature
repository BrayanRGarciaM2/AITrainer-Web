# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-25.md
@web @HU-25
Característica: HU-25 · Importar y combinar datos
  Como persona que entrena, quiero combinar un respaldo con los datos actuales para recuperar información sin sobrescribir ni duplicar sesiones.

  @E2E-25-F01 @pendiente
  Escenario: F01 · Recuperar una copia compatible (RF-23).
    Dado Un entorno vacío y una copia con sesiones y decisiones.
    Cuando Importo el archivo.
    Entonces Se recuperan los registros y la siguiente rutina se calcula desde el historial.

  @E2E-25-F02 @pendiente
  Escenario: F02 · Hacer repetible la importación (RF-23).
    Dado Un archivo contiene una sesión, una revisión y una caminata.
    Cuando Lo importo dos veces.
    Entonces Se conserva una instancia de cada registro y la segunda importación no incrementa contadores.

  @E2E-25-F03 @pendiente
  Escenario: F03 · Rechazar contradicciones sin cambios parciales (RF-23).
    Dado Una copia contiene un registro nuevo y otro con identidad conocida pero carga diferente.
    Cuando Intento combinar.
    Entonces Se indica el conflicto y ninguno de los dos cambios se aplica.

  @E2E-25-F04 @pendiente
  Escenario: F04 · Distinguir sesiones similares con identidad distinta (RF-23).
    Dado Dos sesiones válidas comparten rutina, fecha y resultados sin vínculo explícito.
    Cuando Las importo.
    Entonces Ambas permanecen visibles con sus identidades.

  @E2E-25-F05 @recorrido
  Escenario: F05 · Comprobar los recuentos de la importación (RF-23).
    Dado Está seleccionada una copia compatible con cuatro registros nuevos, dos duplicados exactos y ningún conflicto.
    Cuando Abro la importación, reviso la vista previa y combino los datos.
    Entonces Los tres recuentos coinciden con el archivo. Se incorporan cuatro registros y se informa de los dos duplicados omitidos.

  @E2E-25-N01 @pendiente
  Escenario: N01 · Rechazar una versión desconocida u origen incompatible (RNF-08).
    Dado Dispongo de una copia con versión desconocida y otra de un libro distinto.
    Cuando Intento restaurarlas por separado.
    Entonces Se informa la incompatibilidad correspondiente y el plan activo no cambia.

  @E2E-25-N02 @pendiente
  Escenario: N02 · Recuperarse de falta de espacio (RNF-05).
    Dado La validación es correcta pero no cabe la copia.
    Cuando Intento confirmar y vuelvo a abrir.
    Entonces Permanece el historial anterior sin registros parciales y no se informa éxito.

  @E2E-25-N03 @pendiente
  Escenario: N03 · Validar estructura y enlaces antes de confirmar (RNF-09).
    Dado La copia incluye una estructura inválida o una referencia peligrosa.
    Cuando La selecciono.
    Entonces Se impide cargar contenido inseguro y los datos locales siguen utilizables.

  @E2E-25-N04 @pendiente
  Escenario: N04 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para importar y combinar datos en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-25-N05 @pendiente
  Escenario: N05 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Datos y respaldos» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Importar respaldo → Combinar datos» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-25-N06 @pendiente
  Escenario: N06 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Combinar un archivo de ejemplo ya seleccionado» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Cada cantidad se anuncia junto a su categoría. Un conflicto se comunica con texto y deja la confirmación inactiva hasta resolverlo. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
