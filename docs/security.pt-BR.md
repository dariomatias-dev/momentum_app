# Política de segurança

<p align="center">
<a href="security.md">English</a> · <a href="security.es.md">Español</a> · <strong>Português (BR)</strong>
</p>

## Versões com suporte

A única versão com suporte é a branch `main` atual. As correções são aplicadas nela e não voltam para versões antigas.

## Reportando uma vulnerabilidade

Por favor, não abra uma issue pública. Reporte em privado [no GitHub](https://github.com/dariomatias-dev/momentum_app/security/advisories/new), com:

- qual é o problema e o que ele permite;
- os passos para reproduzir;
- o commit de onde você compilou e o sistema em que testou.

É um projeto de código aberto de uma pessoa só, sem prazo formal de resposta. Todo relato é lido e respondido.

## Dados e permissões

O app não tem conta nem servidor, e o build de release não pede acesso à rede, o que `test/security/android_permissions_test.dart` vigia. Tarefas e hábitos ficam num banco local, sem criptografia, e os ajustes nas preferências da plataforma. O backup do sistema operacional pode incluí-los.

No Android ele pede para enviar notificações e para reagendá-las depois de reiniciar, e usa a vibração.

## Escopo

Os problemas relevantes são locais: como um backup importado é tratado e como os dados são guardados. Um arquivo de backup tem tamanho limitado e é conferido por inteiro antes de qualquer substituição. O backup exportado é um arquivo em texto puro: guarde onde só você possa ler.
