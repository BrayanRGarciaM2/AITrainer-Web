# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-26.md
@web @HU-26
Característica: HU-26 · Guardar en una carpeta autorizada
  Como persona que entrena, quiero elegir una carpeta de respaldo para guardar mis cambios fuera del almacenamiento privado de la aplicación mientras uso la aplicación.

  @E2E-26-F01 @pendiente
  Escenario: F01 · Combinar antes de escribir (RF-24).
    Dado La carpeta contiene una sesión diferente de la que está guardada en el dispositivo.
    Cuando Autorizo la conexión.
    Entonces Se valida la copia y tanto la carpeta como el dispositivo conservan ambas sesiones.

  @E2E-26-F02 @pendiente
  Escenario: F02 · Iniciar y actualizar una carpeta vacía (RF-24).
    Dado Autorizo una carpeta vacía.
    Cuando Guardo una revisión con la aplicación abierta.
    Entonces Encuentro el respaldo completo actualizado y las vistas de plan, historial, estado y progreso con la misma identidad de copia.

  @E2E-26-F03 @pendiente
  Escenario: F03 · Respetar la desconexión (RF-24).
    Dado He conectado una carpeta.
    Cuando La desconecto y guardo otra actividad.
    Entonces La actividad queda en el dispositivo y la carpeta no cambia ni se reconecta sola al abrir de nuevo.

  @E2E-26-F04 @pendiente
  Escenario: F04 · Detener la escritura ante un cambio externo (RF-24).
    Dado Otro proceso modifica la copia principal después de conectar.
    Cuando Solicito guardar de nuevo.
    Entonces Se pide reconectar y revisar los cambios y se conserva el archivo modificado externamente.

  @E2E-26-F05 @recorrido
  Escenario: F05 · Entender qué carpeta se autoriza (RF-24).
    Dado La carpeta de prueba es compatible, el dispositivo admite acceso y no existe una autorización previa.
    Cuando Abro Carpeta de respaldo, elijo la carpeta y autorizo el acceso.
    Entonces La solicitud indica qué se leerá y escribirá. Tras la autorización veo el nombre de la carpeta conectada y cómo desconectarla.

  @E2E-26-N01 @pendiente
  Escenario: N01 · Exigir autorización explícita y limitada (RNF-07).
    Dado No he seleccionado una carpeta.
    Cuando Abro la gestión de datos y rechazo el permiso o uso un entorno sin esa capacidad.
    Entonces No se lee ni escribe en ninguna carpeta y siguen disponibles descarga e importación manuales.

  @E2E-26-N02 @pendiente
  Escenario: N02 · Proteger una copia dañada (RNF-05).
    Dado La carpeta existente tiene una copia ilegible o solo vistas sin el respaldo principal.
    Cuando Intento conectarla.
    Entonces Se avisa del problema y no se modifica ningún archivo ni el historial previo.

  @E2E-26-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para guardar en una carpeta autorizada en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-26-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Datos y respaldos» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Carpeta de respaldo → Elegir carpeta → Autorizar carpeta» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 3 acciones y 2 niveles de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-26-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Autorizar una carpeta de ejemplo» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El permiso explica su finalidad antes de aceptarlo. Si se rechaza, el foco retorna al control de carpeta y la descarga manual queda disponible. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
