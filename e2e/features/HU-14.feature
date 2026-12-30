# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-14.md
@web @HU-14
Característica: HU-14 · Reiniciar el reloj de la sesión
  Como persona que entrena, quiero reiniciar el reloj al comenzar a entrenar para excluir la preparación previa sin borrar las series ni alterar los descansos.

  @E2E-14-F01 @pendiente
  Escenario: F01 · Excluir el tiempo previo al reinicio (RF-33).
    Dado Abro a las 18:00.
    Cuando Reinicio a las 18:10 y termino a las 18:45.
    Entonces La cuenta arranca en 00:00, resumen e historial indican 35 minutos y se conserva la apertura a las 18:00.

  @E2E-14-F02 @pendiente
  Escenario: F02 · Preservar sesión y descanso activo (RF-33).
    Dado Hay una serie realizada, otra omitida y 40 segundos de descanso restantes.
    Cuando Reinicio el total.
    Entonces Se mantienen identificador, posición, cargas, notas, RIR, omisiones y vencimiento del descanso.

  @E2E-14-F03 @pendiente
  Escenario: F03 · Tomar como base el último reinicio (RF-33).
    Dado Ya apareció un aviso de una hora.
    Cuando Reinicio a las 19:10 y otra vez a las 19:15.
    Entonces El aviso previo desaparece, no reaparece a las 20:10 y vuelve a las 20:15.

  @E2E-14-F04 @pendiente
  Escenario: F04 · Restringir la acción al entrenamiento activo (RF-33).
    Dado Estoy en el resumen.
    Cuando Consulto el resumen, regreso al entrenamiento y finalmente lo guardo.
    Entonces Solo durante el entrenamiento activo puedo reiniciar y el historial queda inmutable.

  @E2E-14-F05 @recorrido
  Escenario: F05 · Anticipar el efecto de reiniciar el total (RF-33).
    Dado La sesión acumula 18:24 y tiene un descanso activo con 40 segundos pendientes.
    Cuando Solicito reiniciar, reviso la comparación y confirmo en el mismo instante de prueba.
    Entonces Antes de confirmar veo 18:24 y 00:00. Después el total es 00:00 y siguen pendientes los 40 segundos de descanso.

  @E2E-14-N01 @pendiente
  Escenario: N01 · Persistir la nueva base sin perder intervalos (RNF-05).
    Dado Reinicio a las 18:10 tras un descanso medido.
    Cuando Restauro la copia en otro entorno a las 18:20 y vuelvo a abrir la sesión original.
    Entonces Ambos indican 10 minutos, conservan el descanso anterior y mantienen la misma próxima rutina.

  @E2E-14-N02 @pendiente
  Escenario: N02 · Admitir versiones previas y rechazar bases imposibles (RNF-08).
    Dado Un borrador antiguo carece de inicio efectivo y una copia distinta lo sitúa después del final.
    Cuando Los recupero por separado.
    Entonces El antiguo usa la apertura y la copia contradictoria se rechaza sin alterar sesiones guardadas.

  @E2E-14-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para reiniciar el reloj de la sesión en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-14-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tiempo de sesión» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Reiniciar tiempo → Reiniciar tiempo» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 2 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-14-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Reiniciar el total de sesión» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Los dos valores tienen etiquetas de tiempo actual y posterior. Cancelar es alcanzable antes de confirmar con el teclado. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
