<br>
<div align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter">
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart">
  <img src="https://img.shields.io/badge/Material%203-757575?style=for-the-badge&logo=materialdesign&logoColor=white" alt="Material 3">
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white" alt="Android">
  <img src="https://img.shields.io/badge/iOS-000000?style=for-the-badge&logo=apple&logoColor=white" alt="iOS">
  <img src="https://img.shields.io/badge/Web-4285F4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="Web">
  <img src="https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=macos&logoColor=white" alt="macOS">
</div>
<br>
<div align="center">
  <a href="https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml"><img src="https://github.com/dariomatias-dev/momentum_app/actions/workflows/ci.yaml/badge.svg" alt="CI"></a>
  <a href="https://codecov.io/gh/dariomatias-dev/momentum_app"><img src="https://codecov.io/gh/dariomatias-dev/momentum_app/branch/main/graph/badge.svg" alt="Cobertura"></a>
  <img src="https://img.shields.io/badge/lints-very__good__analysis-blueviolet?style=flat" alt="very_good_analysis">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-green.svg" alt="Licença MIT"></a>
</div>
<br>

<p align="center">
  <a href="README.md">English</a> · <a href="README.es.md">Español</a> · <strong>Português (BR)</strong>
</p>

<h1 align="center">Momentum</h1>

<p align="center">
  Um app em Material 3 Expressive para tarefas, hábitos e o ritmo da sua semana, totalmente offline, em celulares, tablets, dobráveis, na web e no macOS.
  <br>
  <a href="#sobre-o-projeto"><strong>Explore a documentação »</strong></a>
  <br>
  <br>
  <a href="https://dariomatias-dev.github.io/momentum_app/">Ver Demonstração</a>
  ·
  <a href="https://github.com/dariomatias-dev/momentum_app/issues">Reportar Bug</a>
  ·
  <a href="https://github.com/dariomatias-dev/momentum_app/issues">Solicitar Funcionalidade</a>
</p>

## Sumário

- [Sobre o Projeto](#sobre-o-projeto)
- [Prévia](#prévia)
- [Funcionalidades](#funcionalidades)
- [Plataformas](#plataformas)
- [Tecnologias](#tecnologias)
- [Arquitetura](#arquitetura)
- [Começando](#começando)
- [Scripts](#scripts)
- [Testes](#testes)
- [Publicação](#publicação)
- [Documentação](#documentação)
- [Contribuindo](#contribuindo)
- [Segurança](#segurança)
- [Licença](#licença)
- [Autor](#autor)

## Sobre o Projeto

O **Momentum** reúne em uma tela as tarefas do dia, os hábitos a manter e uma pontuação semanal. Tudo fica guardado no aparelho: não há conta, servidor nem rastreamento.

Ele também é uma vitrine do Material 3 Expressive no Flutter. As formas se transformam quando algo é concluído, as animações usam molas, as cores podem seguir o papel de parede e o layout passa de uma barra inferior no celular para um trilho e dois painéis em tablets, dobráveis abertos e computadores. A versão web roda no navegador em [dariomatias-dev.github.io/momentum_app](https://dariomatias-dev.github.io/momentum_app/).

## Prévia

### Gravações

<table align="center">
  <tr>
    <th align="center">Passeio no celular</th>
    <th align="center">Dobrável abrindo e fechando</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-phone/tour.gif" width="220" alt="Passeio no celular"></td>
    <td align="center"><img src="docs/media/android-foldable/fold.gif" width="476" alt="Dobrável abrindo e fechando"></td>
  </tr>
</table>

### Celulares

<table align="center">
  <tr>
    <th align="center"></th>
    <th align="center">Hoje</th>
    <th align="center">Tarefas</th>
    <th align="center">Hábitos</th>
    <th align="center">Estatísticas</th>
  </tr>
  <tr>
    <td align="center"><b>Android, claro</b></td>
    <td align="center"><img src="docs/media/android-phone/today_light.png" width="160" alt="Hoje"></td>
    <td align="center"><img src="docs/media/android-phone/tasks_light.png" width="160" alt="Tarefas"></td>
    <td align="center"><img src="docs/media/android-phone/habits_light.png" width="160" alt="Hábitos"></td>
    <td align="center"><img src="docs/media/android-phone/stats_light.png" width="160" alt="Estatísticas"></td>
  </tr>
  <tr>
    <td align="center"><b>iPhone, escuro</b></td>
    <td align="center"><img src="docs/media/ios-phone/today_dark.png" width="160" alt="Hoje"></td>
    <td align="center"><img src="docs/media/ios-phone/tasks_dark.png" width="160" alt="Tarefas"></td>
    <td align="center"><img src="docs/media/ios-phone/habits_dark.png" width="160" alt="Hábitos"></td>
    <td align="center"><img src="docs/media/ios-phone/stats_dark.png" width="160" alt="Estatísticas"></td>
  </tr>
</table>

### Tablets

<table align="center">
  <tr>
    <th align="center">Tablet Android · Hoje</th>
    <th align="center">Tablet Android · Estatísticas</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-tablet/today_light.png" width="380" alt="Hoje"></td>
    <td align="center"><img src="docs/media/android-tablet/stats_light.png" width="380" alt="Estatísticas"></td>
  </tr>
</table>

<table align="center">
  <tr>
    <th align="center">iPad · Hoje</th>
    <th align="center">iPad · Detalhe do hábito</th>
    <th align="center">iPad · Estatísticas</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/ios-tablet/today_light.png" width="240" alt="Hoje"></td>
    <td align="center"><img src="docs/media/ios-tablet/habit_detail_light.png" width="240" alt="Detalhe do hábito"></td>
    <td align="center"><img src="docs/media/ios-tablet/stats_light.png" width="240" alt="Estatísticas"></td>
  </tr>
</table>

### Dobrável

<table align="center">
  <tr>
    <th align="center">Fechado · Hoje</th>
    <th align="center">Aberto · Hoje</th>
    <th align="center">Aberto · Detalhe do hábito</th>
  </tr>
  <tr>
    <td align="center"><img src="docs/media/android-foldable/today_light_closed.png" width="150" alt="Fechado"></td>
    <td align="center"><img src="docs/media/android-foldable/today_light_open.png" width="320" alt="Aberto"></td>
    <td align="center"><img src="docs/media/android-foldable/habit_detail_light_open.png" width="320" alt="Aberto"></td>
  </tr>
</table>

Todas as capturas, por aparelho e tema, estão listadas em [docs/media](docs/media/README.pt-BR.md).

## Funcionalidades

- **Hoje**: o progresso do dia, os hábitos previstos, as tarefas na ordem que você escolher, a oferta noturna de passar o que sobrou para amanhã e um resumo semanal.
- **Tarefas**: prioridades, categorias, checklists, datas e horários, repetição, lembretes, busca e filtros, com deslizar para concluir ou excluir e desfazer.
- **Hábitos**: dias da semana escolhidos, contadores diários, sequências, folgas e um calendário do histórico para corrigir qualquer dia.
- **Estatísticas**: uma pontuação semanal de momentum, tarefas por dia, um mapa de atividade, a consistência dos hábitos e conquistas comemoradas quando alcançadas.
- **Personalização**: tema claro, escuro ou do sistema, cores de destaque, estilos de paleta, as cores do sistema e redução de animações.
- **Layout adaptável**: barra inferior no celular, trilho a partir de 600 px e dois painéis a partir de 840 px, mantendo o estado de cada tela quando a janela muda de tamanho.
- **Seus dados**: guardados no aparelho, com exportação e importação em um arquivo JSON e dados de exemplo para experimentar o app.
- **Idiomas**: inglês, espanhol, português e chinês.
- **Acessibilidade**: rótulos para leitores de tela, texto grande sem cortes e formas que nunca dependem só da cor.

## Plataformas

| Plataforma | Lembretes | Dados |
| --- | --- | --- |
| Android | Sim | SQLite |
| iOS | Sim | SQLite |
| Web | Não | Armazenamento do navegador |
| macOS | Não | SQLite |

## Tecnologias

- **Framework**: [Flutter](https://flutter.dev/) e [Dart](https://dart.dev/), com a versão fixada pelo [FVM](https://fvm.app/)
- **Interface**: [material_ui](https://pub.dev/packages/material_ui) e um design system próprio em `packages/app_ui`
- **Estado e injeção de dependências**: [Riverpod](https://riverpod.dev/) 3 com geração de código
- **Rotas**: [go_router](https://pub.dev/packages/go_router) com rotas tipadas
- **Persistência**: [drift](https://pub.dev/packages/drift) sobre SQLite e [shared_preferences](https://pub.dev/packages/shared_preferences)
- **Modelos**: [freezed](https://pub.dev/packages/freezed)
- **Lembretes**: [flutter_local_notifications](https://pub.dev/packages/flutter_local_notifications) e [permission_handler](https://pub.dev/packages/permission_handler)
- **Qualidade**: [mocktail](https://pub.dev/packages/mocktail), testes golden e [very_good_analysis](https://pub.dev/packages/very_good_analysis)

## Arquitetura

O app é organizado por funcionalidade (`lib/src/features/`: `today`, `tasks`, `habits`, `stats`, `achievements`, `reminders`, `backup`, `settings` e `splash`), cada uma dividida em `data`, `domain` e `presentation`. Um domínio é Dart puro, e uma funcionalidade só acessa o domínio de outra; um teste quebra o build quando uma dessas regras é violada.

```
lib/src/
├── core/       o que não é de uma funcionalidade só
└── features/   uma pasta por funcionalidade
    └── <feature>/{data, domain, presentation}

packages/app_ui/   tokens, tema e componentes
```

O código transversal fica em `lib/src/core`, e o design system em `packages/app_ui`, um pacote separado que nunca importa o app. As regras de camadas e as decisões por trás delas estão em [docs/architecture.pt-BR.md](docs/architecture.pt-BR.md).

## Começando

Requisitos: [FVM](https://fvm.app/), que fixa a versão do Flutter SDK usada pelo projeto, e Git. Todos os comandos abaixo usam `fvm flutter` em vez de um `flutter` direto.

```sh
git clone https://github.com/dariomatias-dev/momentum_app.git
cd momentum_app
fvm install
fvm flutter pub get
```

Depois, rode o app em um aparelho, um emulador, o navegador ou o Mac:

```sh
fvm flutter run               # Android, iOS
fvm flutter run -d chrome     # web
fvm flutter run -d macos      # macOS
```

## Scripts

Os scripts auxiliares ficam em `scripts/`, na ordem de uso: qualidade primeiro, depois as mídias da documentação.

| Comando | Descrição |
| --- | --- |
| `scripts/verify.sh [--all \| --app \| --app-ui] [--skip-tests]` | Roda o que a CI roda: regenera o código e as traduções (falhando se o que está commitado estiver desatualizado), depois formatação, análise, testes e cobertura, nos pacotes com mudanças. `--all` verifica tudo. |
| `scripts/check_l10n.sh [arb-dir]` | Falha quando os arquivos ARB divergem nas chaves ou uma chave do modelo não tem descrição. |
| `scripts/check_coverage.sh <lcov-file> <minimum>` | Falha quando a cobertura de linhas fica abaixo do mínimo, sem contar o código gerado. |
| `scripts/check_docs.sh` | Falha quando um documento não tem uma seção em um dos idiomas, cita um caminho que não existe ou traz mídia acima do limite de tamanho. |
| `scripts/media/capture_all.sh` | Liga cada aparelho, captura todas as imagens e vídeos da documentação e desliga os aparelhos. |
| `scripts/media/screenshots.sh [target...]` | Captura todas as telas nos alvos escolhidos em `docs/media/<target>/`. |
| `scripts/media/record.sh [target...]` | Grava o passeio pelo app nos alvos escolhidos e gera as prévias em GIF. |

## Testes

848 testes de unidade, de widget e golden: 574 no app e 274 em `packages/app_ui`. Eles ficam em `test/`, espelhando `lib/src/`, e usam overrides de `ProviderContainer`, fakes e um relógio fixo, para que toda execução e todo golden sejam iguais. Seis fluxos em `integration_test/` conduzem o app real em um aparelho, do primeiro uso aos backups e lembretes.

```sh
fvm flutter test                                                # o app
(cd packages/app_ui && fvm flutter test)                        # o design system
fvm flutter test integration_test/*_flow_test.dart -d <device>  # os fluxos, em um aparelho
./scripts/verify.sh --all                                       # o mesmo gate da CI
```

O gate falha com código gerado ou traduções desatualizados, formatação, avisos do analisador, testes falhando e cobertura abaixo destes mínimos:

| Escopo | Mínimo |
| --- | --- |
| App | 90% |
| `packages/app_ui` | 95% |
| Domínios das funcionalidades | 100% |

## Publicação

Todo pull request e todo push na `main` rodam a pipeline de CI: a verificação de vulnerabilidades das dependências, a verificação da documentação, o gate de qualidade do app e de `packages/app_ui`, os fluxos em um emulador Android e o build de um APK de release. Quando a CI passa na `main`, a versão web é gerada e publicada no GitHub Pages. Os detalhes estão em [docs/contributing.pt-BR.md](docs/contributing.pt-BR.md).

## Documentação

| Documento | O que cobre |
| --- | --- |
| [Arquitetura](docs/architecture.pt-BR.md) | Organização, regras de camadas e a decisão por trás de cada subsistema |
| [Design system](docs/design-system.pt-BR.md) | Tokens, formas, movimento, temas e o layout de janelas grandes |
| [Catálogo de componentes](packages/app_ui/README.pt-BR.md) | O que `packages/app_ui` contém, e o limite que o mantém independente do app |
| [Desempenho](docs/performance.pt-BR.md) | Como o app mantém os quadros no tempo, e como isso é medido |
| [Dependências](docs/dependencies.pt-BR.md) | Por que as dependências menos óbvias estão lá, e como atualizá-las |
| [Contribuindo](docs/contributing.pt-BR.md) | Configuração, o gate local, o que a CI verifica e a convenção de commits |
| [Política de segurança](docs/security.pt-BR.md) | Como reportar uma vulnerabilidade em privado, e o que está no escopo |

## Contribuindo

Contribuições são bem-vindas. Antes de abrir um pull request, rode o gate local, que executa as mesmas verificações da CI:

```sh
./scripts/verify.sh
```

Veja [docs/contributing.pt-BR.md](docs/contributing.pt-BR.md) para a configuração, a convenção de commits e as regras de branch.

## Segurança

Encontrou uma vulnerabilidade? Não abra uma issue pública: siga a [política de segurança](docs/security.pt-BR.md).

## Licença

Distribuído sob a **Licença MIT**. Veja o arquivo [LICENSE](LICENSE) para mais informações.

## Autor

Desenvolvido por **Dário Matias Sales**:

- **Portfólio**: [dariomatias-dev](https://dariomatias-dev.com)
- **GitHub**: [dariomatias-dev](https://github.com/dariomatias-dev)
- **Email**: [dariomatias.dev@gmail.com](mailto:dariomatias.dev@gmail.com)
- **Instagram**: [@dariomatias_dev](https://instagram.com/dariomatias_dev)
- **LinkedIn**: [linkedin.com/in/dariomatias-dev](https://linkedin.com/in/dariomatias-dev)
