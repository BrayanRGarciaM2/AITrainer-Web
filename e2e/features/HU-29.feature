# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-29.md
@web @HU-29
Característica: HU-29 · Hacer el calentamiento guiado
  Como persona que entrena, quiero que la aplicación identifique los músculos que voy a trabajar y genere un calentamiento con los ejercicios guardados para prepararme para los ejercicios de la sesión que elegí.

  @E2E-29-F01 @pendiente
  Escenario: F01 · Identificar los músculos de la sesión elegida (RF-34).
    Dado La sugerencia trabaja piernas y la sesión elegida contiene E1 para pecho y tríceps y E2 para hombros y tríceps.
    Cuando Solicito el calentamiento.
    Entonces La guía se basa en pecho, tríceps y hombros, sin incluir pasos exclusivos de piernas.

  @E2E-29-F02 @pendiente
  Escenario: F02 · Generar el calentamiento a partir de los músculos (RF-34).
    Dado El catálogo de prueba incluye C1 para pecho y tríceps, C2 para hombros y C3 para piernas.
    Cuando Inicio la guía de E1 y E2.
    Entonces Aparecen C1 y C2 una sola vez cada uno, en el orden del catálogo, con nombre, instrucciones y duración o repeticiones.

  @E2E-29-F03 @pendiente
  Escenario: F03 · Regenerar ante cambios en los ejercicios (RF-34).
    Dado Dos versiones de «Superior A» comparten nombre y E1, pero solo la primera incluye E2.
    Cuando Inicio una sesión nueva con cada versión.
    Entonces Con E1 y E2 obtengo C1 y C2. Con E1 solamente obtengo C1 y desaparece C2.

  @E2E-29-F04 @pendiente
  Escenario: F04 · Evitar repeticiones por músculo o por serie (RF-34).
    Dado E1 y E2 tienen tres series cada uno y comparten tríceps. C1 cubre pecho y tríceps.
    Cuando Genero la guía.
    Entonces C1 aparece una sola vez aunque lo justifiquen varios músculos, ejercicios y series.

  @E2E-29-F05 @pendiente
  Escenario: F05 · Detectar datos o cobertura insuficientes (RF-34).
    Dado Pruebo por separado E2 sin músculos, un catálogo sin C2 y un C2 sin instrucciones ni cantidad.
    Cuando Solicito generar el calentamiento de E1 y E2.
    Entonces Veo qué ejercicio o músculo falta cubrir. No se ofrece una guía como completa ni se sustituye por otra. Siguen disponibles el temporizador y «Ya calenté».

  @E2E-29-F06 @pendiente
  Escenario: F06 · Pasar a fuerza sin registrar series ficticias (RF-34).
    Dado La guía está disponible.
    Cuando La completo sin reloj, con cuenta de 6 u 8 minutos o elijo «Ya calenté» en sesiones independientes.
    Entonces Llego al primer ejercicio de fuerza sin series realizadas, descansos añadidos ni avance del ciclo.

  @E2E-29-F07 @recorrido
  Escenario: F07 · Relacionar el primer paso con los músculos previstos (RF-34).
    Dado La rutina elegida contiene pecho y tríceps y hay calentamientos guardados que cubren ambos.
    Cuando Abro Calentamiento guiado desde la preparación.
    Entonces Veo los músculos previstos sin duplicados y el primer paso aplicable del catálogo con su posición y duración o repeticiones. Puedo avanzar sin iniciar un reloj obligatorio.

  @E2E-29-N01 @pendiente
  Escenario: N01 · Conservar la guía generada al reanudar (RNF-05).
    Dado La guía contiene C1 y C2 y estoy en C2 cuando cambia el catálogo del plan.
    Cuando Vuelvo a abrir la aplicación y continúo el borrador.
    Entonces Retomo C2 con las instrucciones originales, sin recalcular con el nuevo catálogo ni perder el progreso.

  @E2E-29-N02 @pendiente
  Escenario: N02 · Generar sin conexión (RNF-02).
    Dado El plan y el catálogo están en el dispositivo y aún no se ha generado la guía.
    Cuando Desactivo la red e inicio la guía de E1 y E2.
    Entonces Obtengo C1 y C2 y puedo completarlos sin solicitar servicios externos.

  @E2E-29-N03 @pendiente
  Escenario: N03 · Facilitar el seguimiento en pantalla pequeña (RNF-03).
    Dado C1 se mide en segundos y C2 en repeticiones.
    Cuando Recorro la guía en una pantalla pequeña.
    Entonces Puedo leer instrucciones y unidades y pasar de un ejercicio al siguiente mediante toque sin depender del puntero.

  @E2E-29-N04 @pendiente
  Escenario: N04 · Obtener resultados reproducibles (RNF-11).
    Dado Dos sesiones tienen nombres distintos, los mismos músculos y la misma versión del catálogo.
    Cuando Genero ambas guías.
    Entonces Los identificadores, el orden y las cantidades de los pasos coinciden.

  @E2E-29-N05 @pendiente
  Escenario: N05 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para hacer el calentamiento guiado en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-29-N06 @pendiente
  Escenario: N06 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Preparar sesión» con los datos de F07 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Calentamiento guiado» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F07 con un máximo de 1 acción y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-29-N07 @pendiente
  Escenario: N07 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Comenzar el calentamiento según los músculos» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El paso, su posición y la cantidad se anuncian juntos. El nombre de cada músculo está disponible en texto y el avance es operable por teclado. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
