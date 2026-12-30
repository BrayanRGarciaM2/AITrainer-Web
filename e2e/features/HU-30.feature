# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-30.md
@web @HU-30
Característica: HU-30 · Consultar el mapa muscular
  Como persona que entrena, quiero ver en un mapa corporal qué músculos trabaja cada ejercicio y cuáles incluye la rutina completa para saber qué zonas voy a entrenar y con qué movimientos.

  @E2E-30-F01 @pendiente
  Escenario: F01 · Mostrar la vista anterior y posterior del ejercicio (RF-35).
    Dado El plan asocia el press de pecho en suelo con pecho y tríceps.
    Cuando Abro el mapa en modo Ejercicio.
    Entonces Veo pecho señalado por delante y tríceps por detrás. Ambos nombres aparecen en texto y las demás zonas quedan neutras.

  @E2E-30-F02 @pendiente
  Escenario: F02 · Actualizar el mapa al cambiar de ejercicio (RF-35).
    Dado Estoy viendo el press de pecho en suelo.
    Cuando Paso al remo unilateral apoyado, asociado a espalda y bíceps.
    Entonces El título, las zonas y la lista cambian a espalda y bíceps. Desaparecen las marcas de pecho y tríceps.

  @E2E-30-F03 @pendiente
  Escenario: F03 · Resumir la rutina elegida sin repetir músculos (RF-35).
    Dado Elijo Superior A del ejemplo con press, remo, elevaciones laterales y curl.
    Cuando Selecciono Rutina.
    Entonces Aparecen una sola vez pecho, tríceps, espalda, bíceps y deltoides lateral. El conjunto coincide con los músculos que usa HU-29 para preparar el calentamiento.

  @E2E-30-F04 @pendiente
  Escenario: F04 · Explicar por qué se destaca una zona (RF-35).
    Dado En Superior A, tanto el remo como el curl trabajan bíceps según el plan.
    Cuando Selecciono bíceps en la figura o en la lista.
    Entonces Veo Remo unilateral apoyado y Curl unilateral de bíceps, sin repeticiones por serie ni ejercicios ajenos.

  @E2E-30-F05 @pendiente
  Escenario: F05 · Distinguir información parcial y ausente (RF-35).
    Dado Pruebo una rutina con un ejercicio sin músculos, otro con un nombre sin zona gráfica y otra rutina sin asociaciones.
    Cuando Abro cada mapa.
    Entonces Conservo las zonas conocidas, el nombre sin correspondencia en la lista y el aviso del ejercicio incompleto. Si faltan todos los datos, se muestran las figuras neutras y un mensaje de información no disponible.

  @E2E-30-F06 @pendiente
  Escenario: F06 · Respetar el plan de la sesión al reanudar (RF-35).
    Dado El borrador utiliza la versión A y el plan actual B cambió los músculos de un ejercicio.
    Cuando Retomo la sesión y consulto su mapa.
    Entonces El mapa y el calentamiento utilizan A. Una sesión nueva utiliza B.

  @E2E-30-F07 @recorrido
  Escenario: F07 · Cambiar del mapa del ejercicio al de la rutina (RF-35).
    Dado El ejercicio elegido trabaja pecho y tríceps y otro ejercicio de la rutina añade espalda.
    Cuando Abro Músculos y cambio a Rutina.
    Entonces Se actualizan el título, las vistas corporales y la lista. Aparece espalda junto a pecho y tríceps y cada zona enlaza con los ejercicios que la trabajan.

  @E2E-30-N01 @pendiente
  Escenario: N01 · Consultar el mapa sin conexión (RNF-02).
    Dado El plan y las figuras están disponibles en el dispositivo.
    Cuando Desactivo la red y alterno entre Ejercicio y Rutina.
    Entonces Veo las dos figuras, los nombres y los ejercicios asociados sin descargar recursos externos.

  @E2E-30-N02 @pendiente
  Escenario: N02 · Ofrecer una alternativa accesible al color y al toque (RNF-04).
    Dado Navego con teclado y lector de pantalla sin distinguir los colores.
    Cuando Cambio de vista y selecciono un músculo desde la lista.
    Entonces Se anuncian el modo, el músculo y los ejercicios asociados. El foco permanece visible y al cerrar vuelve al control de origen.

  @E2E-30-N03 @pendiente
  Escenario: N03 · Mantener las etiquetas legibles en pantalla pequeña (RNF-03).
    Dado La pantalla tiene 360 píxeles de ancho y el plan contiene nombres largos.
    Cuando Recorro las dos vistas con el dedo.
    Entonces Puedo leer cada nombre y seleccionar cada zona desde la lista sin desplazamiento horizontal, textos superpuestos ni acciones que exijan pasar el puntero.

  @E2E-30-N04 @pendiente
  Escenario: N04 · Consultar sin alterar la sesión (RNF-05).
    Dado He registrado una serie y queda un descanso activo.
    Cuando Abro el mapa, cambio de modo, selecciono una zona y vuelvo.
    Entonces Se conservan el ejercicio, la serie, el borrador y la hora de vencimiento del descanso. El ciclo permanece en el mismo paso.

  @E2E-30-N05 @pendiente
  Escenario: N05 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para consultar el mapa muscular en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-30-N06 @pendiente
  Escenario: N06 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Guía del ejercicio» con los datos de F07 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Músculos → Rutina» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F07 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-30-N07 @pendiente
  Escenario: N07 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Consultar los músculos de la rutina» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El cambio de alcance mantiene el foco y anuncia la selección. La lista permite explorar los mismos músculos y ejercicios sin tocar la silueta. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
