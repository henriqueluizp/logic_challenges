# Logic Challenges

Plataforma para praticar lógica de programação.
O app e feito em Flutter.

## Objetivo
- Oferecer desafios curtos e objetivos, sem dependencia de IA.
- Permitir que a comunidade contribua com novos desafios via JSON.
- Manter o codigo do app separado do repositorio de desafios.

## Repositorios
- **App (este repo)**: codigo do Flutter
- **Desafios (`challenge_bank`)**: JSONs com os desafios

## Politica de contribuicao
Este repositorio nao aceita PRs de desafios.
Para contribuir com desafios, use o repo `challenge_bank` e envie PR la.

Repositorio de desafios:
[challenge_bank](https://github.com/henriqueluizp/challenge_bank)

## Como funciona
- O app consome desafios em JSON de um repositorio publico.
- Cada linguagem tem um arquivo em `challenges/{languageId}.json`.
- O progresso do usuario (concluido) e salvo localmente com Hive.


## Estrutura do app
- `lib/core`: tema, responsividade, configuracao
- `lib/features`: features por dominio (home, challenges)

## Repositorio de desafios
Veja o README em `challenge_bank/README.md` para o formato dos JSONs e regras.
