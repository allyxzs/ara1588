<p align="center"><img src="assets/demo.gif" alt="ARA 1588 demo" width="720"></p>

<p align="center"><img src="assets/logo.svg" alt="ARA 1588 logo" width="120"></p>

# ARA 1588 — Funeral Rights Notebook

**Detalhe um orçamento funerário, identifique cobranças não divulgadas e opcionais e mantenha sua lista de direitos do consumidor em um caderno tranquilo.**

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![CI](https://github.com/allyxzs/ara1588/actions/workflows/ci.yml/badge.svg)

## O que faz

O ARA 1588 é um agente local e privado (quiet memorial notebook). Você fornece uma lista JSON de itens — cada um com valor (USD), peso/prioridade, estado (disclosed / not disclosed), sinal de atenção (optional / upsell), deslocamento em dias e grupo — e ele calcula pontuação ponderada, totais, sinalizados, atrasados e observações concretas, como lacunas de alta prioridade. Tudo roda na sua máquina; a demo usa dados fictícios fixos (data de referência 2026-12-18).

- Trilingual interface EN (default) / PT / ES with selector and saved preference
- CLI + local JSON API, deterministic offline demo, chart SVG from the code itself
- Go, standard library only, zero dependencies

## Interface

![ARA 1588](assets/print.png)

## Gráfico gerado pelo próprio código

![chart](assets/grafico.svg)

## Rodar localmente

```bash
./bin/ara1588 demo
./bin/ara1588 review exemplo/orcamento.json
./bin/ara1588 grafico assets/grafico.svg
./bin/ara1588 serve   # http://127.0.0.1:15880
make check
```

## Demo determinística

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

## Entrada de exemplo

`exemplo/orcamento.json` — fictional, fixed data, fully offline.

## API local

| Method | Route | Description |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"agente":"ara1588","porta":15880}` |
| GET | `/api/demo` | deterministic demo summary |
| POST | `/api/review` | analyze a JSON body in the example format |

## Testes

Os testes cobrem a pontuação central, o gráfico determinístico, a demo e a interface trilíngue (dicionários EN/PT/ES com as mesmas chaves, seletor de idioma e os três READMEs linkados).

```bash
make check
```

## Privacidade

Escuta somente em 127.0.0.1, sem rede externa, sem CDN, sem telemetria, só biblioteca padrão, zero dependências. Seus dados nunca saem da máquina.

## Limites honestos

Limites honestos: esta ferramenta só organiza as informações que você fornece. Não é aconselhamento jurídico e não substitui advogado, defensor público, tribunal, mediador, árbitro, órgão de defesa do consumidor, regulador funerário ou de cemitérios, nem qualquer outro profissional qualificado ou órgão oficial. Regras, taxas, direitos e prazos variam por lugar e mudam com o tempo — confirme tudo com a autoridade competente ou um profissional qualificado antes de agir.

## Licença

MIT © 2026 allyxzs
