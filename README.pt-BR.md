# Organizador de Acessórios de Moda · ARA 4866

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4866/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4866/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Organizador de Acessórios de Moda logo">

**Organizador de acessórios de moda com fichas, coleções, registros e divisão de responsabilidades.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Organizador de acessórios de moda com fichas, coleções, registros e divisão de responsabilidades. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Tudo no seu gancho: etiquete tecidos, moldes e aviamentos uma vez e a preparação para de comer a primeira meia hora na máquina.
- Acessório carrega o look e o desgaste: confira costura da alça, forro e ferragens, e guarde bolsas preenchidas para manterem a forma.
- Progresso é informação, não pressão: uma semana de costura mais lenta é dado para o plano, e o descanso de mãos e olhos vem antes da pressa para a prova.
- Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; nada sobre seu guarda-roupa, suas medidas corporais ou você é enviado a lugar nenhum.

![Screenshot](assets/print.png)

## Como rodar

Você precisa de [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:48660> — EN por padrão, PT/ES no seletor (preferência salva).

## Exemplo real (demo determinística)

Entradas (veja `exemplo/entrada.json`):

- **Itens a organizar (acessórios de moda)** = `22.0`
- **Já organizados** = `5.5`
- **Organizados por semana** = `2.0`
- **Semanas disponíveis** = `9.0`

Saídas:

- **Falta organizar**: `16.5`
- **Necessário por semana**: `1.83`
- **Projeção de organizados**: `22.0`
- **Progresso até aqui (%)**: `25.0`

```console
$ ./bin/ara4866 demo
Fashion Accessories Organizer
{"agent": "ara4866", "name": "Fashion Accessories Organizer", "inputs": [22.0, 5.5, 2.0, 9.0], "result": [16.5, 1.83, 22.0, 25.0]}
$ ./bin/ara4866 calculate 22.0 5.5 2.0 9.0 1
```

![Número principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interface web trilíngue |
| `GET /api/health` | `{"ok":true,"agent":"ara4866","port":48660}` |
| `GET /api/demo` | Demo determinística em JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib ligado só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e em `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seu guarda-roupa e suas medidas corporais nunca saem desta máquina; exportar e importar são arquivos JSON locais sob seu controle.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho, e medidas corporais ficam só neste aparelho. Respeite direitos autorais de moldes e desenhos; use moldes comerciais sob a licença deles. Acessório carrega o look e o desgaste: confira costura da alça, forro e ferragens, e guarde bolsas preenchidas para manterem a forma.

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso conferido à mão, fator de ritmo, validação, limites educativos nos três idiomas, export/import local, página trilíngue, exemplo de acessibilidade - link de pular, foco visível, aria-live, movimento reduzido, texto alternativo - READMEs ligados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Parte da família ARA (48xx · Moda, Têxtil & Vestuário).
