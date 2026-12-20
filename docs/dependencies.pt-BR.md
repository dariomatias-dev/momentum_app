# Notas sobre dependências

<p align="center">
<a href="dependencies.md">English</a> · <a href="dependencies.es.md">Español</a> · <strong>Português (BR)</strong>
</p>

As versões em `pubspec.yaml` são faixas com acento circunflexo; os lockfiles versionados decidem o que é compilado. Aqui só entra o que merece nota.

## Flutter 3.50.1

Fixado em `.fvmrc`, para que as execuções locais e o CI usem o mesmo SDK.

## `material_ui`

O Material vem deste pacote, porque a biblioteca dentro do SDK está obsoleta.

## `intl`

A versão é ditada pelo `flutter_localizations`.

## `sqlite3`

A versão 3 já traz os binários nativos do SQLite, então `sqlite3_flutter_libs` não é necessário.

## SQLite na web

O navegador não tem SQLite nativo, por isso `web/` traz o `sqlite3.wasm`, das publicações do `sqlite3`, e o `drift_worker.js`, das do `drift`. Cada um precisa ter a mesma versão do `pubspec.lock`: troque-os ao atualizar qualquer um dos dois pacotes.

## `json_annotation`

Exigido diretamente, porque o código de serialização gerado usa os tipos dele.

## Dublês de teste

`fake_async` controla os temporizadores. `file_picker_platform_interface` e `shared_preferences_platform_interface` substituem o seletor de arquivos e as preferências.

## Build Android

Gradle 9.5.0, plugin Android para Gradle 9.3.1 e Kotlin 2.4.20. O app compila contra o SDK 37, exigido pelos plugins de notificação e permissão, e faz desugaring da biblioteca de tempo do Java que eles usam em sistemas antigos.

## Verificando atualizações

As atualizações são feitas à mão:

```sh
fvm flutter pub outdated
```
