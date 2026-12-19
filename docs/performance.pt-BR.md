# Desempenho

<p align="center">
<a href="performance.md">English</a> · <a href="performance.es.md">Español</a> · <strong>Português (BR)</strong>
</p>

A meta são quadros estáveis a 60 e 120 Hz, e nenhum trabalho enquanto nada muda na tela.

## Regras

1. **Derivar uma vez.** Estatísticas, agrupamentos e ordenações são providers, recalculados só quando os dados mudam.
2. **Reconstruir pouco.** Um widget observa só o que mostra, com `select` quando precisa de uma parte, o mais baixo possível na árvore.
3. **Nenhuma animação ociosa.** Um ticker ativo força um quadro a cada atualização da tela. Os ciclos param quando não há o que mostrar e com animações reduzidas.
4. **Isolar o que repinta.** Ondas, gráficos, calendário, formas giratórias e o fundo do herói ficam atrás de um `RepaintBoundary`.
5. **Formas baratas.** Os caminhos das formas em repouso são guardados em cache, até `kPolarPathCacheSize`. Formas em transição não, porque cada quadro é novo.
6. **Escrita fora do quadro.** O estado muda na hora e o disco é gravado por trás.
7. **Telas mantidas vivas.** As quatro abas guardam o estado num paginador, e só a barra de navegação acompanha a posição.
8. **Sem espera forçada na abertura.** A animação de abertura roda enquanto os dados carregam, e é pulada com animações reduzidas.
9. **Tema pronto antes do primeiro quadro.** Os ajustes e o destaque do sistema são lidos antes, com no máximo 300 ms para o destaque. Esquemas e temas ficam em cache.
10. **Listas longas são construídas sob demanda**, com os construtores builder.

## Como medir

Nunca meça um build de debug. `integration_test/perf_test.dart` rola 500 tarefas, troca de abas e marca um hábito, e falha quando o percentil 90 de build ou raster passa de 16 ms:

```sh
fvm flutter drive --profile --no-dds \
  --driver test_driver/perf_driver.dart \
  --target integration_test/perf_test.dart
```

Os tempos vão para `build/perf_report.json` quando a execução passa, e para o log em todos os casos. Meça num aparelho físico: os tempos de raster de um emulador variam demais para julgar. A mesma execução está disponível manualmente no CI.

No DevTools, a visão de desempenho mostra os quadros acima do limite, o rastreio de reconstruções mostra o que reconstrói e o destaque de repintura mostra o que repinta.

## Antes de abrir um pull request

- Nenhuma animação repetida sem condição de parada.
- Derivações novas num provider, não no `build`.
- Listas longas usam builders.
- `./scripts/verify.sh` passa.
