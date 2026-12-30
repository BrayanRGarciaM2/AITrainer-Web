// Convenciones del cliente de pruebas. El estado inicial se describe en el Dado de la HU.
export type Route = { fixture: string, start: string, actions: string[], expect: string[], depth: number }
export const routes: Record<string, Route> = {
  "E2E-01-F05": {
    "fixture": "fresh-cycle",
    "start": "Tu entrenamiento",
    "actions": [],
    "expect": [
      "Superior A",
      "Inferior B",
      "Empezar rutina",
      "Cambiar"
    ],
    "depth": 0
  },
  "E2E-02-F05": {
    "fixture": "ready",
    "start": "Tu entrenamiento",
    "actions": [
      "Empezar rutina"
    ],
    "expect": [
      "Preparar sesión",
      "Superior A",
      "Calentamiento guiado",
      "Solo temporizador",
      "Ya calenté"
    ],
    "depth": 1
  },
  "E2E-03-F05": {
    "fixture": "change",
    "start": "Tu entrenamiento",
    "actions": [
      "Cambiar",
      "Inferior A",
      "Usar Inferior A"
    ],
    "expect": [
      "Tu entrenamiento",
      "Inferior A",
      "Piernas"
    ],
    "depth": 1
  },
  "E2E-04-F05": {
    "fixture": "draft",
    "start": "Retomar un borrador",
    "actions": [
      "Retomar un borrador",
      "Continuar sesión"
    ],
    "expect": [
      "Press de pecho en suelo",
      "Serie 2 de 2",
      "1 de 12"
    ],
    "depth": 1
  },
  "E2E-05-F05": {
    "fixture": "discard",
    "start": "Sesión sin terminar",
    "actions": [
      "Respaldar y descartar",
      "Respaldar y descartar"
    ],
    "expect": [
      "descarga",
      "descartado"
    ],
    "depth": 1
  },
  "E2E-06-F05": {
    "fixture": "warm-clock",
    "start": "Preparar sesión",
    "actions": [
      "Solo temporizador",
      "Iniciar cuenta"
    ],
    "expect": [
      "05:59",
      "calentamiento"
    ],
    "depth": 1
  },
  "E2E-07-F04": {
    "fixture": "preferences",
    "start": "Tu entrenamiento",
    "actions": [
      "Sonido y pantalla",
      "Aviso sonoro",
      "Guardar preferencias"
    ],
    "expect": [
      "Preferencias actualizadas"
    ],
    "depth": 1
  },
  "E2E-08-F05": {
    "fixture": "active",
    "start": "Tu entrenamiento",
    "actions": [
      "Sesión"
    ],
    "expect": [
      "Press de pecho en suelo",
      "Serie 2 de 2",
      "Descanso",
      "Registrar serie",
      "Técnica",
      "Músculos"
    ],
    "depth": 1
  },
  "E2E-09-F04": {
    "fixture": "technique",
    "start": "Press de pecho en suelo",
    "actions": [
      "Técnica"
    ],
    "expect": [
      "Técnica",
      "Preparación",
      "Ejecución",
      "Press de pecho en suelo"
    ],
    "depth": 1
  },
  "E2E-10-F06": {
    "fixture": "save-set",
    "start": "Press de pecho en suelo",
    "actions": [
      "Registrar serie",
      "Guardar e iniciar descanso"
    ],
    "expect": [
      "Descanso entre series",
      "02:00",
      "Press de pecho en suelo"
    ],
    "depth": 1
  },
  "E2E-11-F05": {
    "fixture": "skip",
    "start": "Press de pecho en suelo",
    "actions": [
      "Editar u omitir",
      "Omitir esta serie"
    ],
    "expect": [
      "Serie omitida"
    ],
    "depth": 1
  },
  "E2E-12-F06": {
    "fixture": "extend-rest",
    "start": "01:30",
    "actions": [
      "+15 s"
    ],
    "expect": [
      "01:45",
      "02:15"
    ],
    "depth": 0
  },
  "E2E-13-F04": {
    "fixture": "elapsed",
    "start": "Press de pecho en suelo",
    "actions": [
      "Tiempo de sesión"
    ],
    "expect": [
      "Tiempo de sesión",
      "18:24",
      "Volver al ejercicio"
    ],
    "depth": 1
  },
  "E2E-14-F05": {
    "fixture": "reset",
    "start": "18:24",
    "actions": [
      "Reiniciar tiempo",
      "Reiniciar tiempo"
    ],
    "expect": [
      "00:00",
      "Tiempo de sesión"
    ],
    "depth": 1
  },
  "E2E-15-F05": {
    "fixture": "completed",
    "start": "Resumen y fecha",
    "actions": [
      "Confirmar resumen",
      "Guardar entrenamiento"
    ],
    "expect": [
      "Entrenamiento guardado",
      "Inferior A"
    ],
    "depth": 1
  },
  "E2E-16-F04": {
    "fixture": "summary",
    "start": "Press de pecho en suelo",
    "actions": [
      "Revisar sesión"
    ],
    "expect": [
      "Resumen y fecha",
      "Fecha",
      "Ejercicios",
      "Registros",
      "Tiempo"
    ],
    "depth": 1
  },
  "E2E-17-F05": {
    "fixture": "partial",
    "start": "Resumen y fecha",
    "actions": [
      "Revisar sesión parcial",
      "Repetir esta rutina",
      "Guardar mi decisión"
    ],
    "expect": [
      "Sesión parcial guardada",
      "Superior A"
    ],
    "depth": 1
  },
  "E2E-18-F05": {
    "fixture": "schedule",
    "start": "Tu progreso",
    "actions": [
      "Programar revisiones",
      "4 sesiones",
      "Guardar frecuencia"
    ],
    "expect": [
      "4 sesiones",
      "1 sesión"
    ],
    "depth": 1
  },
  "E2E-19-F05": {
    "fixture": "energy",
    "start": "Tu progreso",
    "actions": [
      "Registrar revisión",
      "4",
      "Guardar revisión"
    ],
    "expect": [
      "Energía",
      "4"
    ],
    "depth": 1
  },
  "E2E-20-F05": {
    "fixture": "compare",
    "start": "Tu entrenamiento",
    "actions": [
      "Progreso"
    ],
    "expect": [
      "Tu progreso",
      "2 may",
      "14 may",
      "72 kg",
      "71,5 kg"
    ],
    "depth": 1
  },
  "E2E-21-F05": {
    "fixture": "rest-day",
    "start": "Tu progreso",
    "actions": [
      "Descanso o caminata",
      "Descanso",
      "Guardar actividad"
    ],
    "expect": [
      "Actividad registrada"
    ],
    "depth": 1
  },
  "E2E-22-F05": {
    "fixture": "history",
    "start": "Tu entrenamiento",
    "actions": [
      "Historial",
      "Inferior B"
    ],
    "expect": [
      "Inferior B",
      "12 de mayo",
      "42 min"
    ],
    "depth": 1
  },
  "E2E-23-F05": {
    "fixture": "export-one",
    "start": "Historial",
    "actions": [
      "Exportar entrenamientos",
      "Descargar JSON"
    ],
    "expect": [
      "descarga"
    ],
    "depth": 1
  },
  "E2E-24-F04": {
    "fixture": "backup",
    "start": "Datos y respaldos",
    "actions": [
      "Copia completa",
      "Descargar copia"
    ],
    "expect": [
      "descarga"
    ],
    "depth": 1
  },
  "E2E-25-F05": {
    "fixture": "merge",
    "start": "Datos y respaldos",
    "actions": [
      "Importar respaldo",
      "Combinar datos"
    ],
    "expect": [
      "4 registros",
      "2 duplicados"
    ],
    "depth": 1
  },
  "E2E-26-F05": {
    "fixture": "authorized-folder",
    "start": "Datos y respaldos",
    "actions": [
      "Carpeta de respaldo",
      "Elegir carpeta",
      "Autorizar carpeta"
    ],
    "expect": [
      "Entrenamientos",
      "Desconectar"
    ],
    "depth": 2
  },
  "E2E-27-F05": {
    "fixture": "partial-save",
    "start": "Tu entrenamiento",
    "actions": [
      "Datos"
    ],
    "expect": [
      "Datos y respaldos",
      "Guardado",
      "Reintentar"
    ],
    "depth": 1
  },
  "E2E-28-F04": {
    "fixture": "upgrade",
    "start": "Datos y respaldos",
    "actions": [
      "Actualizar plan",
      "Activar nueva versión"
    ],
    "expect": [
      "Plan actualizado",
      "versión 2"
    ],
    "depth": 1
  },
  "E2E-29-F07": {
    "fixture": "warm-muscles",
    "start": "Preparar sesión",
    "actions": [
      "Calentamiento guiado"
    ],
    "expect": [
      "Calentamiento guiado",
      "Paso 1",
      "Pecho",
      "Tríceps",
      "Siguiente paso"
    ],
    "depth": 1
  },
  "E2E-30-F07": {
    "fixture": "routine-map",
    "start": "Press de pecho en suelo",
    "actions": [
      "Músculos",
      "Rutina"
    ],
    "expect": [
      "Mapa muscular",
      "Pecho",
      "Tríceps",
      "Espalda",
      "Remo"
    ],
    "depth": 1
  }
}
