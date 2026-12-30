# language: es
# https://github.com/BrayanRGarciaM2/AITrainer/blob/fecf8650d16399421887c2ac3e97324339a942c2/docs/front/specs/HU-27.md
@web @HU-27
Característica: HU-27 · Comprobar el estado del guardado
  Como persona que entrena, quiero comprobar dónde se ha guardado cada copia para detectar fallos antes de cerrar la aplicación.

  @E2E-27-F01 @pendiente
  Escenario: F01 · Separar los destinos durante el guardado (RF-25).
    Dado Una carpeta conectada aún no termina de escribir.
    Cuando Registro una revisión y observo los cambios.
    Entonces Se confirma el dispositivo y la carpeta pasa por pendiente y guardando antes de confirmar su copia.

  @E2E-27-F02 @pendiente
  Escenario: F02 · Diferenciar un fallo del archivo principal (RF-25).
    Dado Se guardó localmente pero falla el respaldo principal.
    Cuando Consulto el estado.
    Entonces El dispositivo sigue guardado, la carpeta indica fallo y puedo descargar una copia.

  @E2E-27-F03 @pendiente
  Escenario: F03 · Informar del fallo de una vista (RF-25).
    Dado El archivo principal se guardó y falla la vista de progreso.
    Cuando Abro los detalles.
    Entonces Se indica que el respaldo completo existe y se identifica la vista de progreso pendiente.

  @E2E-27-F04 @pendiente
  Escenario: F04 · No confirmar un guardado local fallido (RF-25).
    Dado El almacenamiento local rechaza la operación.
    Cuando Intento guardar.
    Entonces Se presenta un fallo local y una alternativa de respaldo sin afirmar éxito.

  @E2E-27-F05 @recorrido
  Escenario: F05 · Identificar qué parte del guardado requiere atención (RF-25).
    Dado El guardado local y la copia principal funcionaron, pero falló una vista de consulta.
    Cuando Entro en Datos.
    Entonces Identifico por separado los dos éxitos y el fallo. La opción de reintentar indica que solo actualizará la vista fallida.

  @E2E-27-N01 @pendiente
  Escenario: N01 · Distinguir éxito parcial y total sin depender del color (RNF-10).
    Dado Hay una vista pendiente.
    Cuando Reviso el estado y vuelvo a guardar con éxito.
    Entonces La descripción pasa de copia parcial a completa únicamente después de actualizar la vista.

  @E2E-27-N02 @pendiente
  Escenario: N02 · Hacer perceptible el error (RNF-04).
    Dado Uso lector de pantalla durante una escritura fallida.
    Cuando Se actualiza el estado.
    Entonces Puedo identificar el destino fallido y alcanzar la acción de recuperación con teclado.

  @E2E-27-N03 @pendiente
  Escenario: N03 · Usar lenguaje de entrenamiento en la interfaz (RNF-12).
    Dado Abro la vista para comprobar el estado del guardado en móvil y web.
    Cuando Reviso la pantalla, los estados alternativos aplicables, los avisos y los diálogos, incluidos el título, la ruta visible y los nombres accesibles.
    Entonces Los textos propios de la aplicación describen acciones o datos de entrenamiento. No aparecen códigos de historias, casos, requisitos, pruebas, componentes ni paquetes, ni selectores de historias. Se conservan cantidades y posiciones reales.

  @E2E-27-N04 @pendiente
  Escenario: N04 · Limitar acciones y profundidad del recorrido (RNF-13).
    Dado Parto de «Tu entrenamiento» con los datos de F05 y los valores propuestos en la ficha.
    Cuando Realizo el recorrido «Datos» con toque y luego con ratón, en ejecuciones independientes.
    Entonces En cada formato se cumple el resultado de F05 con un máximo de 1 acción y 1 nivel de profundidad. Se mantienen los avisos y confirmaciones requeridos.

  @E2E-27-N05 @pendiente
  Escenario: N05 · Mantener la jerarquía y el acceso a los controles (RNF-14).
    Dado La vista de «Comprobar el estado del guardado» se presenta a 320, 390, 900 y 1366 px de ancho o su equivalente lógico.
    Cuando Recorro los controles con entrada táctil o ratón y repito con teclado y lector de pantalla en los entornos compatibles.
    Entonces Cada destino tiene su propia etiqueta de estado y la acción de reintento anuncia qué destino afecta, incluso sin iconos. Los controles se alcanzan en orden, con nombre y foco visible. Sus áreas activas miden al menos 44 × 44 unidades lógicas, sin recortes ni desplazamiento horizontal de la página.
