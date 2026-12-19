# Arquitetura

<p align="center">
<a href="architecture.md">English</a> · <a href="architecture.es.md">Español</a> · <strong>Português (BR)</strong>
</p>

Este documento vai um nível além de uma visão geral. É para quem vai alterar o código deste repositório: onde cada arquivo fica, por que cada camada existe e como as peças conversam.

## Estrutura

```
lib/
├── main.dart              ponto de entrada
├── l10n/                  arquivos ARB e traduções geradas
└── src/
    ├── app.dart           o MaterialApp: tema, idioma, roteador
    ├── core/              o que nenhuma funcionalidade possui sozinha
    │   ├── app_data.dart  dados e ações compartilhados entre funcionalidades
    │   ├── bootstrap.dart o que acontece antes do primeiro quadro
    │   ├── database/      banco drift, tabelas, DAOs, dados de exemplo
    │   ├── errors/        captura de erros e tela de falha na abertura
    │   ├── navigation/    rotas e navegadores
    │   ├── notifications/ notificações locais
    │   ├── permissions/   permissão de notificação
    │   ├── presentation/  ícones, cores e textos de valores do domínio
    │   ├── services/      relógio, ids, arquivos, versão, cores do sistema
    │   ├── shell/         o início com as abas, a barra e o trilho
    │   ├── storage/       preferências de chave e valor
    │   ├── utils/         chaves de data, dias da semana, fila de escrita
    │   └── widgets/       widgets compartilhados que leem o estado do app
    └── features/
        ├── achievements/  conquistas e a comemoração
        ├── backup/        exportar, importar e apagar
        ├── habits/        lista, editor e detalhe
        ├── reminders/     quais notificações agendar
        ├── settings/      tema, movimento, notificações e dados
        ├── splash/        a animação de abertura
        ├── stats/         indicadores e gráficos
        ├── tasks/         lista e editor
        └── today/         o dia num relance
packages/app_ui/           o design system
```

## Camadas

Cada funcionalidade se divide em até três camadas, e só tem as que precisa.

- `domain` é Dart puro: entidades, regras e interfaces de repositório. Não importa Flutter, gerência de estado nem armazenamento.
- `data` implementa as interfaces de `domain` e as fornece.
- `presentation` contém view models, telas e widgets.

Uma funcionalidade importa apenas o `domain` de outra. Todo o resto que cruza funcionalidades passa por `lib/src/core/app_data.dart`, ou é entregue à tela pelo shell como um construtor. `test/architecture_test.dart` falha quando uma regra é quebrada.

## Organização dos widgets

Uma tela fica em `presentation/screens/`, compõe widgets e é dona dos callbacks. Um componente usado por uma só tela fica em `presentation/widgets/<screen_name>/`, um widget público por arquivo, sem métodos que constroem widgets.

Um widget que não sabe nada sobre o app pertence a `packages/app_ui`. Um que lê o estado do app e serve a várias funcionalidades pertence a `lib/src/core/widgets/`.

## Gerência de estado

O estado fica com o Riverpod, com providers gerados a partir de anotações. Entidades e estados de tela são imutáveis, criados com freezed.

Um view model muda o estado na hora e grava por trás. As escritas rodam uma de cada vez por `lib/src/core/utils/write_queue.dart`, então chegam ao disco na ordem pedida, e uma falha é reportada sem parar as seguintes.

A hora atual sempre vem do provider do relógio, nunca de `DateTime.now()`, para que os testes possam pará-lo.

## Navegação

As rotas são tipadas e geradas com go_router, em `lib/src/core/navigation/app_router.dart`: o início, os ajustes e o detalhe de um hábito. Um endereço desconhecido vai para o início. O código fora do roteador navega pelas classes de `lib/src/core/navigation/navigators/`.

As quatro abas do início não são rotas. São páginas de uma única tela, com barra em janelas estreitas e trilho nas largas.

## Persistência

Tarefas e hábitos ficam num banco SQLite, via drift. As tabelas estão em `lib/src/core/database/tables/`: tarefas, suas subtarefas, hábitos, e os dias em que um hábito foi concluído, ficou pela metade ou teve folga. As chaves estrangeiras são ligadas em toda conexão.

O esquema está na versão 1 e é exportado para `drift_schemas/`. Mudá-lo exige uma versão nova, uma migração e um teste dessa migração.

Os ajustes ficam nas preferências de chave e valor da plataforma, atrás de `lib/src/core/storage/key_value_storage.dart`.

Um backup é um arquivo JSON versionado com as tarefas e os hábitos. Ele é lido e conferido por inteiro antes de qualquer substituição.

## Tratamento de erros

`lib/src/core/errors/error_handlers.dart` leva a um único relator as falhas do framework, da plataforma e de futures soltos. Se o app não consegue abrir, `lib/src/core/errors/app_failure_screen.dart` avisa e oferece tentar de novo.

## Design system (`packages/app_ui`)

O pacote é dono do tema, dos tokens de espaçamento, raio, tamanho e duração, das molas de movimento, das formas e dos componentes. Não sabe nada sobre o app.

O movimento respeita o ajuste de animações reduzidas e o do sistema, e o retorno tátil pode ser desligado.

## Testes

`./scripts/verify.sh` é o portão de qualidade: regenera o código e depois roda formatação, análise, testes e os mínimos de cobertura, que são 90% no app, 95% no `app_ui` e 100% em cada `domain`.

- `test/` espelha `lib/`, com testes de unidade e de widget e dublês em `test/helpers/`.
- `test/golden/` guarda capturas das telas e dos componentes.
- `test/accessibility/` confere áreas de toque, rótulos, contraste e texto grande.
- `integration_test/` controla o app de verdade num aparelho, sobre um banco em memória.
