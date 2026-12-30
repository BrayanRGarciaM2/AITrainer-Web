# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-17.md
@web @HU-17
Característica: HU-17 · Decidir si una sesión parcial cuenta
  Como persona que entrena, quiero decidir si una sesión parcial cuenta en el ciclo para conservar lo realizado y elegir si repito la rutina o avanzo.

  @E2E-17-F01 @pendiente
  Escenario: F01 · Evitar una elección implícita (RF-19).
    Dado Hay una realizada de doce.
    Cuando Intento guardar sin decidir.
    Entonces Se solicita avanzar o mantener y todavía no existe un entrenamiento guardado.

  @E2E-17-F02 @pendiente
  Escenario: F02 · Contabilizar una parcial (RF-19).
    Dado La sesión parcial corresponde a Superior A.
    Cuando Elijo avanzar y guardo.
    Entonces Inferior A queda a continuación y la revisión suma una sesión.

  @E2E-17-F03 @pendiente
  Escenario: F03 · Conservar sin avanzar (RF-19).
    Dado La sesión parcial corresponde a Superior A.
    Cuando Elijo mantener y guardo.
    Entonces Superior A queda como siguiente y el contador de revisión no aumenta.

  @E2E-17-F04 @pendiente
  Escenario: F04 · No pedir decisión en una sesión completa (RF-19).
    Dado Todos los registros previstos están realizados.
    Cuando Abro el resumen.
    Entonces No se exige decisión y al guardar se avanza una vez.

  @E2E-17-F05 @recorrido
  Escenario: F05 · Previsualizar la próxima rutina de una sesión parcial (RF-19).
    Dado Faltan tres de los doce registros de Superior A y aún no decidí si debe avanzar el ciclo.
    Cuando Abro la decisión parcial, elijo repetir y guardo la decisión.
    Entonces Antes de guardar se anticipa Superior A y después se confirma que la sesión parcial no avanzó el ciclo.

  @E2E-17-N01 @pendiente
  Escenario: N01 · Recuperar ambas decisiones (RNF-05).
    Dado Tengo dos copias independientes, una por cada decisión.
    Cuando Restauro cada una en un entorno vacío.
    Entonces Cada resultado y su decisión permanecen unidos por la identidad de la sesión y reproducen el paso esperado.

  @E2E-17-N02 @pendiente
  Escenario: N02 · Explicar el efecto de elegir (RNF-10).
    Dado Se muestra una sesión parcial.
    Cuando Reviso las dos opciones antes de confirmar.
    Entonces Se entiende qué rutina seguirá en cada caso y que ambas opciones conservan los resultados.

  @E2E-17-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para decidir si una sesión parcial cuenta en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-17-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Resumen y fecha» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Revisar sesión parcial → Repetir esta rutina → Guardar mi decisión» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 3 acciones y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-17-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Guardar una sesión parcial sin avanzar» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces El grupo anuncia las alternativas, su efecto en la próxima rutina y la opción elegida. La decisión se entiende sin depender del color. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
