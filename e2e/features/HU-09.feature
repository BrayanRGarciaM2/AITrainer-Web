# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-09.md
@web @HU-09
Característica: HU-09 · Consultar la técnica
  Como persona que entrena, quiero consultar las instrucciones del ejercicio actual para repasar la técnica sin perder mi registro.

  @E2E-09-F01 @pendiente
  Escenario: F01 · Abrir la técnica desde la ilustración (RF-09).
    Dado Estoy en un ejercicio con guía completa.
    Cuando Activo la ilustración.
    Entonces Veo la preparación, ejecución, comprobaciones, errores y adaptaciones del ejercicio correcto.

  @E2E-09-F02 @pendiente
  Escenario: F02 · Gestionar fichas parciales (RF-09).
    Dado El plan solo tiene preparación y ejecución.
    Cuando Abro la técnica.
    Entonces Aparecen las secciones presentes sin instrucciones inventadas.

  @E2E-09-F03 @pendiente
  Escenario: F03 · Permitir una demostración externa voluntaria (RF-09).
    Dado La guía tiene una referencia segura.
    Cuando Elijo abrirla y regreso.
    Entonces El destino coincide con el plan y la serie en edición conserva sus valores.

  @E2E-09-F04 @recorrido
  Escenario: F04 · Consultar instrucciones del ejercicio activo (RF-09).
    Dado Estoy en el press de pecho y existe una ficha local con instrucciones.
    Cuando Abro Técnica desde la guía.
    Entonces Se identifica el mismo ejercicio y se muestran preparación y ejecución sin abrir contenido externo automáticamente.

  @E2E-09-N01 @pendiente
  Escenario: N01 · Consultar las instrucciones sin red (RNF-02).
    Dado He descargado el plan y no tengo conexión.
    Cuando Abro la ilustración.
    Entonces La guía local es legible y puedo volver a la serie sin requerir el enlace.

  @E2E-09-N02 @pendiente
  Escenario: N02 · Impedir navegación insegura (RNF-09).
    Dado Una ficha importada contiene un enlace ejecutable o texto con marcado.
    Cuando Intento consultar la referencia.
    Entonces No se ejecuta contenido ni se ofrece el enlace peligroso y el texto aceptado es inerte.

  @E2E-09-N03 @pendiente
  Escenario: N03 · Devolver el foco al cerrar (RNF-04).
    Dado Abro la ficha desde el teclado.
    Cuando Cierro la ficha.
    Entonces El foco vuelve al control del mismo ejercicio.

  @E2E-09-N04 @pendiente
  Escenario: N04 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para consultar la técnica en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-09-N05 @pendiente
  Escenario: N05 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Guía del ejercicio» con los datos de F04 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Técnica» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F04 con un máximo de 1 acción y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-09-N06 @pendiente
  Escenario: N06 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Consultar la ejecución» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces La descripción textual permite seguir el movimiento sin ver la ilustración. Los detalles indican si están expandidos o contraídos. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
