# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-20.md
@web @HU-20
Característica: HU-20 · Comparar medidas y series
  Como persona que entrena, quiero comparar medidas y series equivalentes para interpretar los cambios con el contexto de cada carga.

  @E2E-20-F01 @pendiente
  Escenario: F01 · Comparar medidas compartidas por las dos últimas revisiones (RF-30).
    Dado La primera contiene 77 kg y 81 cm y la segunda solo 75 kg.
    Cuando Abro la comparación.
    Entonces Veo una diferencia de −2 kg y ninguna diferencia calculada para cintura.

  @E2E-20-F02 @pendiente
  Escenario: F02 · Distinguir series equivalentes (RF-30).
    Dado Tengo dos resultados del mismo ejercicio, lado, número, unidad, tipo de carga y origen.
    Cuando Comparo 10 y 12 repeticiones con 10 kg y RIR 3 y 2.
    Entonces Veo ambos resultados, la diferencia de dos repeticiones y ambos RIR.

  @E2E-20-F03 @pendiente
  Escenario: F03 · Excluir registros incompatibles (RF-30).
    Dado Preparo seis pares que difieren solo en ejercicio, lado, número, unidad, tipo de carga u origen respectivamente.
    Cuando Consulto las comparaciones.
    Entonces Ninguno de esos seis pares se mezcla.

  @E2E-20-F04 @pendiente
  Escenario: F04 · Mostrar cambios de carga sin inferir mejora (RF-30).
    Dado Dos series equivalentes usan 12 y 15 kg por mancuerna.
    Cuando Consulto sus resultados.
    Entonces Veo ambas cargas y sus repeticiones sin una conclusión automática de mejora.

  @E2E-20-F05 @recorrido
  Escenario: F05 · Interpretar dos revisiones por fecha (RF-30).
    Dado Las dos últimas revisiones tienen 72 kg el 2 de mayo y 71,5 kg el 14 de mayo.
    Cuando Entro en Progreso.
    Entonces Veo ambas fechas con sus respectivos valores y unidades sin que la interfaz califique el cambio como mejora o deterioro.

  @E2E-20-N01 @pendiente
  Escenario: N01 · Distinguir ausencia de cero (RNF-10).
    Dado Solo hay un resumen histórico sin series y una revisión sin peso.
    Cuando Consulto el progreso.
    Entonces Se indica que faltan datos y no se presentan valores ni diferencias de cero.

  @E2E-20-N02 @pendiente
  Escenario: N02 · Comparar sin conexión (RNF-02).
    Dado Dos entrenamientos detallados están guardados localmente.
    Cuando Desactivo la red y vuelvo a consultar.
    Entonces Obtengo los mismos pares, valores y unidades.

  @E2E-20-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para comparar medidas y series en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-20-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Progreso» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 1 acción y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-20-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Comparar las últimas revisiones» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Al recorrer cada dato se identifica la medida y su fecha, incluso cuando las columnas se apilan en móvil. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
