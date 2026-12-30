# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-05.md
@web @HU-05
Característica: HU-05 · Respaldar y descartar el borrador
  Como persona que entrena, quiero descargar una copia antes de descartar el borrador para conservar lo registrado y poder iniciar otra sesión.

  @E2E-05-F01 @pendiente
  Escenario: F01 · Solicitar confirmación explícita (RF-21).
    Dado Hay series registradas en el borrador.
    Cuando Solicito el descarte.
    Entonces Veo qué se descargará y qué se retirará del dispositivo.

  @E2E-05-F02 @pendiente
  Escenario: F02 · Cancelar sin cambios (RF-21).
    Dado La confirmación está abierta.
    Cuando Cancelo y vuelvo a la sesión.
    Entonces Los resultados y el ejercicio activo siguen intactos.

  @E2E-05-F03 @pendiente
  Escenario: F03 · Respaldar antes de retirar (RF-21).
    Dado Existe un borrador con una serie y un historial previo.
    Cuando Confirmo la descarga y el descarte.
    Entonces Se inicia una copia recuperable con ambos y al reabrir la aplicación solo desaparece el borrador local.

  @E2E-05-F04 @pendiente
  Escenario: F04 · Conservar la continuidad (RF-21).
    Dado Había una recomendación antes de abrir la rutina.
    Cuando Descarto la sesión.
    Entonces No se añade un entrenamiento ni cambia la recomendación.

  @E2E-05-F05 @recorrido
  Escenario: F05 · Reconocer el alcance del descarte (RF-21).
    Dado Hay un borrador de una serie y un historial ya guardado.
    Cuando Solicito respaldar y descartar, leo el aviso y confirmo con respaldo disponible.
    Entonces El aviso identifica la rutina y los datos afectados. Tras el respaldo se retira solo ese borrador y se conserva el historial.

  @E2E-05-N01 @pendiente
  Escenario: N01 · Conservar una vía de recuperación si falla la descarga (RNF-05).
    Dado El dispositivo impide iniciar la descarga.
    Cuando Confirmo el descarte.
    Entonces Se informa del error, sigo pudiendo continuar y puedo reintentar la copia.

  @E2E-05-N02 @pendiente
  Escenario: N02 · Comunicar solo lo comprobado (RNF-10).
    Dado El dispositivo acepta iniciar la descarga.
    Cuando Leo la confirmación.
    Entonces Se indica que empezó la descarga sin asegurar que el archivo quedó guardado en una ruta.

  @E2E-05-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para respaldar y descartar el borrador en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-05-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Sesión sin terminar» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Respaldar y descartar → Respaldar y descartar en la confirmación» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-05-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Respaldar y descartar» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El aviso identifica el riesgo con texto. Cancelar y confirmar tienen nombres inequívocos y el foco inicial no confirma el descarte al pulsar Intro. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
