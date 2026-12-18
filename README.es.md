<p align="center"><img src="assets/demo.gif" alt="ARA 1588 demo" width="720"></p>

<p align="center"><img src="assets/logo.svg" alt="ARA 1588 logo" width="120"></p>

# ARA 1588 — Funeral Rights Notebook

**Detalle un presupuesto funerario, identifique cargos no divulgados y opcionales y mantenga su lista de derechos del consumidor en un cuaderno tranquilo.**

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![CI](https://github.com/allyxzs/ara1588/actions/workflows/ci.yml/badge.svg)

## Qué hace

ARA 1588 es un agente local y privado (quiet memorial notebook). Usted proporciona una lista JSON de elementos — cada uno con importe (USD), peso/prioridad, estado (disclosed / not disclosed), marca de atención (optional / upsell), desplazamiento en días y grupo — y calcula una puntuación ponderada, totales, marcados, vencidos y observaciones concretas, como lagunas de alta prioridad. Todo se ejecuta en su máquina; la demo usa datos ficticios fijos (fecha de referencia 2026-12-18).

- Trilingual interface EN (default) / PT / ES with selector and saved preference
- CLI + local JSON API, deterministic offline demo, chart SVG from the code itself
- Go, standard library only, zero dependencies

## Interfaz

![ARA 1588](assets/print.png)

## Gráfico generado por el propio código

![chart](assets/grafico.svg)

## Ejecutar localmente

```bash
./bin/ara1588 demo
./bin/ara1588 review exemplo/orcamento.json
./bin/ara1588 grafico assets/grafico.svg
./bin/ara1588 serve   # http://127.0.0.1:15880
make check
```

## Demo determinista

```text
ARA 1588 — Funeral Rights Notebook (demo, 2026-12-18)
score 84/100 · items 8 · total 6945.00 USD · done 5/8 · flagged 4 · overdue 0
- Professional services 1450.00 USD disclosed
- Transfer of remains 320.00 USD disclosed
- Casket (mid-range) 2600.00 USD disclosed · optional / upsell
- Embalming 780.00 USD not disclosed · optional / upsell
- Flowers package 420.00 USD not disclosed · optional / upsell
- Death certificates (5 copies) 125.00 USD disclosed
- Cemetery opening fee 950.00 USD disclosed
- Memorial video 300.00 USD not disclosed · optional / upsell
insight: Optional / upsell items: 4 of 8, 59% of the total USD.
insight: Readiness is high; review the flagged items once more before acting.
```

## Entrada de ejemplo

`exemplo/orcamento.json` — fictional, fixed data, fully offline.

## API local

| Method | Route | Description |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"agente":"ara1588","porta":15880}` |
| GET | `/api/demo` | deterministic demo summary |
| POST | `/api/review` | analyze a JSON body in the example format |

## Pruebas

Las pruebas cubren la puntuación central, el gráfico determinista, la demo y la interfaz trilingüe (diccionarios EN/PT/ES con las mismas claves, selector de idioma y los tres README enlazados).

```bash
make check
```

## Privacidad

Escucha solo en 127.0.0.1, sin red externa, sin CDN, sin telemetría, solo biblioteca estándar, cero dependencias. Sus datos nunca salen de la máquina.

## Límites honestos

Límites honestos: esta herramienta solo organiza la información que usted proporciona. No es asesoramiento legal y no sustituye a un abogado, defensor público, tribunal, mediador, árbitro, organismo de protección al consumidor, regulador funerario o de cementerios, ni a ningún otro profesional cualificado u organismo oficial. Las reglas, tarifas, derechos y plazos varían según el lugar y cambian con el tiempo: confirme todo con la autoridad competente o un profesional cualificado antes de actuar.

## Licencia

MIT © 2026 allyxzs
