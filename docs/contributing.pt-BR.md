# Contribuindo

<p align="center">
<a href="contributing.md">English</a> · <a href="contributing.es.md">Español</a> · <strong>Português (BR)</strong>
</p>

## Preparação

A versão do Flutter é fixada em `.fvmrc` e todo comando roda pelo FVM.

```sh
fvm install
fvm flutter pub get
fvm dart run build_runner build
fvm flutter gen-l10n
fvm flutter run
```

Arquivos gerados são versionados. Rode os geradores de novo ao mudar uma classe anotada ou um arquivo ARB.

Quem mantém o projeto ativa os hooks do Git uma vez:

```sh
git config core.hooksPath .githooks
```

## Antes de abrir um pull request

```sh
./scripts/verify.sh        # what changed
./scripts/verify.sh --all  # everything
```

O portão falha se a regeneração mudar um arquivo, e depois confere formatação, análise, testes e cobertura. `./scripts/verify.sh --app` e `--app-ui` conferem um pacote só.

Os testes de captura têm a tag `golden`. Atualize um com `fvm flutter test <file> --update-goldens` e revise a imagem antes de versionar. As capturas pintam cada texto e ícone como um bloco da sua cor, assim saem iguais no macOS e no Linux; os glifos reais são verificados na comparação com as imagens de referência. Os fluxos em aparelho não fazem parte do portão:

```sh
fvm flutter test integration_test/*_flow_test.dart -d <device>
```

## Web

`fvm flutter run -d chrome` executa o app em um navegador e `fvm flutter build web` o compila em `build/web/`. O navegador não dispara lembretes, por isso o app não os oferece ali.

## macOS

`fvm flutter run -d macos` executa o app no Mac e `fvm flutter build macos` o compila. Precisa do Xcode. Como na web, ele não oferece lembretes.

## Capturas e vídeos

`./scripts/media/devices.sh` cria e inicia os aparelhos Android e iOS da mídia, e `./scripts/media/devices.sh down` os desliga. Precisa das ferramentas de linha de comando do Android e do Xcode. Depois `./scripts/media/screenshots.sh` captura neles todas as telas em `docs/media/`. `./scripts/media/record.sh` grava um passeio pelo app no celular e no dobrável: as prévias em GIF vão para lá e os MP4 para `build/media/`. Precisa do `ffmpeg`. `./scripts/media/capture_all.sh` executa os dois, e [o índice de mídia](media/README.pt-BR.md) lista o resultado.

## Mudanças

- Escreva o teste na pasta de `test/` que espelha o arquivo, depois o código.
- Texto visível vai nos quatro arquivos ARB de `lib/l10n/`.
- A documentação sai em inglês, espanhol e português, com as mesmas seções.
- Os commits seguem Conventional Commits: um tipo, um escopo opcional, um assunto em minúsculas e no imperativo com até 72 caracteres e linhas de corpo com até 80.

## O que o CI confere

O fluxo roda em pull requests e em pushes para `main`.

| Job | O que faz |
| --- | --- |
| Vulnerabilities | varre os dois lockfiles contra a base OSV |
| Documentation | links relativos, seções nos três idiomas, caminhos citados e tamanho das mídias |
| momentum | o portão do app, com cobertura no Codecov |
| packages/app_ui | o portão do design system |
| Integration | os fluxos de aparelho num emulador Android |
| Performance | tempos de quadro, só manualmente |
| Build APK | gera e guarda um APK de release |

O hook `pre-push` roda o portão inteiro. No macOS, onde há imagens de referência instaladas, ele também compara as telas com elas.

Quando a CI passa na `main`, o `pages.yaml` publica a versão web no GitHub Pages. O repositório precisa ter o Pages configurado para publicar pelo GitHub Actions.

## Trabalhando com um agente de IA

`CLAUDE.md` guarda as regras que um agente segue aqui. Agentes não rodam comandos do Git que escrevem; os commits são de quem mantém.
