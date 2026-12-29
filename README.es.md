# Cronista de Limpieza y Recolección · ARA 6053

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6053/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6053/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Cronista de Limpieza y Recolección logo">

**Diario de reciclaje doméstico.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Diario de reciclaje doméstico. La demo es sin conexión y determinista: misma entrada, misma salida, siempre.

- Pesa o cuenta una bolsa por semana y anótalo: el diario convierte la buena intención en un hábito visible del hogar.
- Anota lo que la recolección rechazó y por qué; la semana siguiente el mismo material sale bien, y el diario muestra la corrección.
- El progreso es información, no presión: una semana de ciudad más lenta es un dato para el plan, y la vida real marca el ritmo antes que cualquier plazo. Para decisiones de salud o emergencia, busca un profesional calificado o servicios de emergencia.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tus vecinos, tu casa o ti se envía a ningún lugar.

![Captura de pantalla](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:60530> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Entradas del diario planificadas** = `52.0`
- **Entradas escritas** = `13.0`
- **Entradas por semana** = `2.0`
- **Semanas de diario** = `10.0`

Salidas:

- **Entradas que faltan**: `39.0`
- **Necesario por semana**: `3.9`
- **Proyección de entradas**: `33.0`
- **Progreso del diario (%)**: `25.0`

```console
$ ./bin/ara6053 demo
Cleaning & Collection Chronicler
{"agent": "ara6053", "name": "Cleaning & Collection Chronicler", "inputs": [52.0, 13.0, 2.0, 10.0], "result": [39.0, 3.9, 33.0, 25.0]}
$ ./bin/ara6053 calculate 52.0 13.0 2.0 10.0 1
```

![Figura principal por ritmo](assets/grafico.svg)

## API

| Ruta | Descripción |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara6053","port":60530}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va integrada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus vecinos, tu casa y tus notas nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y ningún dato de vecinos o de tu casa se envía a ningún lugar. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. Salud y emergencia son solo educativos: en una emergencia, llama a los servicios de emergencia. Días de recolección, ecopuntos y manejo de árboles siguen los servicios de tu ciudad: verifica los horarios oficiales antes de actuar. Pesa o cuenta una bolsa por semana y anótalo: el diario convierte la buena intención en un hábito visible del hogar.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, exportar/importar local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, un diff del gráfico y una compilación limpia.

## License

MIT © 2026 allyxzs. Parte de la familia ARA (60xx · Barrio, Ciudad y Vida Urbana).
