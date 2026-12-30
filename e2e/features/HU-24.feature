# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-24.md
@web @HU-24
Característica: HU-24 · Descargar una copia completa
  Como persona que entrena, quiero descargar una copia completa para recuperar mi plan, mi progreso y el entrenamiento en curso en otro entorno.

  @E2E-24-F01 @pendiente
  Escenario: F01 · Incluir los datos necesarios para reconstruir la sesión (RF-22, RF-27).
    Dado Hay plan con músculos por ejercicio, catálogo de calentamiento, referencias, sesiones, una parcial, revisiones, caminata y borrador reiniciado.
    Cuando Descargo la copia completa.
    Entonces Contiene la versión del plan, asociaciones musculares, catálogo, guía generada en curso, todos los registros, decisiones, frecuencia de revisión, borrador e inicio efectivo.

  @E2E-24-F02 @pendiente
  Escenario: F02 · Restaurar la continuidad en otro entorno (RF-22).
    Dado Tengo una copia con una parcial que avanza y un borrador.
    Cuando La recupero en un dispositivo vacío.
    Entonces Veo la rutina recalculada, puedo continuar la misma sesión y se conservan sus guías y tiempos.

  @E2E-24-F03 @pendiente
  Escenario: F03 · Mantener el origen de los registros (RF-22, RF-27).
    Dado El plan contiene resúmenes previos y sesiones locales.
    Cuando Consulto la copia restaurada.
    Entonces Las referencias siguen separadas y no se exportan como entrenamientos nuevos.

  @E2E-24-F04 @recorrido
  Escenario: F04 · Conocer el contenido del respaldo antes de descargarlo (RF-22).
    Dado Existen un plan, un borrador, historial y revisiones locales.
    Cuando Abro Copia completa y solicito la descarga.
    Entonces Antes de descargar veo qué datos privados incluye la copia. Se solicita una sola entrega del archivo sin modificar los originales.

  @E2E-24-N01 @pendiente
  Escenario: N01 · Respaldar sin conexión (RNF-02).
    Dado Los datos están en el dispositivo.
    Cuando Desactivo la red y solicito la copia.
    Entonces Obtengo un archivo JSON que puedo recuperar sin conectarme.

  @E2E-24-N02 @pendiente
  Escenario: N02 · Explicar el alcance de la descarga (RNF-10).
    Dado El dispositivo acepta iniciar la descarga.
    Cuando Leo la confirmación.
    Entonces No se afirma que se haya escrito en una carpeta concreta ni que los datos estén en Sheets.

  @E2E-24-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para descargar una copia completa en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-24-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Datos y respaldos» con los datos de F04 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Copia completa → Descargar copia» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F04 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-24-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Solicitar una copia completa» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El aviso de privacidad y las categorías incluidas se leen antes de la descarga. El control se distingue de Importar respaldo. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
