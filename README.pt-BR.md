# Momentum

<p align="center">
<a href="README.md">English</a> · <a href="README.es.md">Español</a> · <strong>Português (BR)</strong>
</p>

[![CI](https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml/badge.svg)](https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml)
[![codecov](https://codecov.io/gh/dariomatias-dev/momentum_app/graph/badge.svg)](https://codecov.io/gh/dariomatias-dev/momentum_app)
![Flutter 3.50.1](https://img.shields.io/badge/Flutter-3.50.1-02569B?logo=flutter)
![Dart 3.14](https://img.shields.io/badge/Dart-%5E3.14-0175C2?logo=dart)
![Material 3 Expressive](https://img.shields.io/badge/Material%203-Expressive-0B57D0)
[![Licença MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)

Tarefas, hábitos e o seu ritmo semanal em um app offline, feito para mostrar o que o Material 3 Expressive faz no Flutter: transformação de formas, animações com molas, cor dinâmica e layouts que se adaptam do celular ao computador.

**[Experimente no navegador](https://dariomatias-dev.github.io/momentum_app/)**

## Sumário

- [Prévia](#prévia)
- [Funcionalidades](#funcionalidades)
- [Plataformas](#plataformas)
- [Tecnologias](#tecnologias)
- [Arquitetura](#arquitetura)
- [Começando](#começando)
- [Testes](#testes)
- [Documentação](#documentação)
- [Licença](#licença)
- [Autor](#autor)

## Prévia

<p align="center">
<img src="docs/media/android-phone/tour.gif" width="300" alt="Um passeio pelo app no celular">
<img src="docs/media/android-foldable/fold.gif" width="330" alt="O app abrindo e fechando em um dobrável">
</p>

### Celular Android

<p align="center">
<img src="docs/media/android-phone/today_light.png" width="200" alt="Hoje">
<img src="docs/media/android-phone/habit_detail_light.png" width="200" alt="Detalhe do hábito">
<img src="docs/media/android-phone/stats_dark.png" width="200" alt="Estatísticas">
<img src="docs/media/android-phone/settings_dark.png" width="200" alt="Ajustes">
</p>

### iPhone

<p align="center">
<img src="docs/media/ios-phone/today_dark.png" width="200" alt="Hoje">
<img src="docs/media/ios-phone/tasks_light.png" width="200" alt="Tarefas">
<img src="docs/media/ios-phone/habits_light.png" width="200" alt="Hábitos">
<img src="docs/media/ios-phone/stats_light.png" width="200" alt="Estatísticas">
</p>

### Tablets

<p align="center">
<img src="docs/media/android-tablet/today_light.png" width="280" alt="Hoje">
<img src="docs/media/android-tablet/habit_detail_light.png" width="280" alt="Detalhe do hábito">
<img src="docs/media/android-tablet/stats_light.png" width="280" alt="Estatísticas">
</p>

<p align="center">
<img src="docs/media/ios-tablet/today_light.png" width="280" alt="Hoje">
<img src="docs/media/ios-tablet/habit_detail_light.png" width="280" alt="Detalhe do hábito">
<img src="docs/media/ios-tablet/stats_light.png" width="280" alt="Estatísticas">
</p>

### Dobrável

<p align="center">
<img src="docs/media/android-foldable/today_light_closed.png" width="200" alt="Dobrável fechado">
<img src="docs/media/android-foldable/today_light_open.png" width="420" alt="Dobrável aberto">
</p>

## Funcionalidades

- **Hoje:** progresso do dia, hábitos, tarefas do dia e uma revisão semanal.
- **Tarefas:** prioridades, categorias, checklists, repetição, busca e filtros.
- **Hábitos:** dias da semana, contadores, sequências, folgas e um calendário do histórico.
- **Estatísticas:** uma pontuação semanal, gráficos, consistência dos hábitos e conquistas.
- **Personalização:** temas claro e escuro, cores de destaque, estilos de paleta, cores do sistema e redução de animações.
- **Seus dados:** guardados no aparelho, com exportação e importação em um arquivo JSON.
- **Idiomas:** inglês, espanhol, português e chinês.

## Plataformas

| Plataforma | Lembretes | Dados |
| --- | --- | --- |
| Android | Sim | SQLite |
| iOS | Sim | SQLite |
| Web | Não | Armazenamento do navegador |
| macOS | Não | SQLite |

## Tecnologias

| Área | Escolha |
| --- | --- |
| Interface | `material_ui`, design system em `packages/app_ui` |
| Estado | Riverpod 3 |
| Navegação | go_router |
| Persistência | drift, shared_preferences |
| Modelos | freezed |
| Ferramentas | FVM, build_runner, very_good_analysis |

## Arquitetura

Cada funcionalidade é uma fatia vertical com domínio em Dart puro, e uma só enxerga o domínio da outra. Um teste garante as regras. Detalhes em [Arquitetura](docs/architecture.pt-BR.md).

```
lib/src/
├── core/       o que não é de uma funcionalidade só
└── features/   uma pasta por funcionalidade
    └── <feature>/{data, domain, presentation}

packages/app_ui/   tokens, tema e componentes
```

## Começando

A versão do Flutter está fixada em `.fvmrc` e todos os comandos passam pelo [FVM](https://fvm.app).

```sh
fvm install
fvm flutter pub get
fvm flutter run               # Android, iOS
fvm flutter run -d chrome     # web
fvm flutter run -d macos      # macOS
```

## Testes

848 testes de unidade, de widget e golden: 574 no app e 274 no design system, além dos fluxos em um aparelho. A verificação de qualidade falha abaixo destes mínimos de cobertura:

| Escopo | Mínimo |
| --- | --- |
| App | 90% |
| `app_ui` | 95% |
| Domínios das funcionalidades | 100% |

```sh
./scripts/verify.sh --all
```

## Documentação

- [Arquitetura](docs/architecture.pt-BR.md)
- [Design system](docs/design-system.pt-BR.md)
- [Desempenho](docs/performance.pt-BR.md)
- [Como contribuir](docs/contributing.pt-BR.md)
- [Segurança](docs/security.pt-BR.md)
- [Dependências](docs/dependencies.pt-BR.md)
- [Catálogo de componentes](packages/app_ui/README.pt-BR.md)

## Licença

Distribuído sob a **licença MIT**. Veja [LICENSE](LICENSE).

## Autor

[dariomatias-dev](https://github.com/dariomatias-dev)
