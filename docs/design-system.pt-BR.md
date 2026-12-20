# Design system

<p align="center">
<a href="design-system.md">English</a> · <a href="design-system.es.md">Español</a> · <strong>Português (BR)</strong>
</p>

O app usa Material 3 Expressive com identidade própria: azul como cor de marca, formas orgânicas e movimento com molas. Os tokens e componentes ficam em `packages/app_ui`, importado como `package:app_ui/app_ui.dart`.

## Princípios

1. **Um herói por tela.** No máximo uma superfície de destaque. O resto é calmo: cartões sobre um fundo suave.
2. **A forma comunica.** Prioridade, estado e conquistas são ditos por forma, cor e texto, nunca só por cor.
3. **Movimento tem causa.** Responde a uma ação ou mudança de estado.
4. **Toda ação responde.** O toque responde na hora, e o que remove algo oferece desfazer.
5. **Sem emojis.** Os ícones são os Material arredondados.

## Cor

`packages/app_ui/lib/src/theme/app_theme.dart` monta os esquemas a partir de uma semente. O usuário escolhe um de seis destaques e quatro estilos de paleta, ou as cores do sistema onde o aparelho as tem.

As superfícies de `packages/app_ui/lib/src/theme/app_surfaces.dart` são `canvas` para o fundo da tela, `card` para o conteúdo e `recessed` para campos e trilhas.

Cada hábito tem uma paleta tonal própria, a partir de um matiz. A tela de detalhe usa dela só os papéis de destaque, então as superfícies continuam neutras. Os papéis de erro ficam para o que está atrasado, é urgente ou destrutivo.

## Tipografia

A fonte é a Roboto Flex, variável, incluída em `packages/app_ui/assets/fonts/`. Os estilos de texto estão em `packages/app_ui/lib/src/theme/app_typography.dart`, com uma variante enfatizada de cada um para títulos.

## Tokens

Nenhuma tela define um valor solto. Espaçamento, raio, tamanho, duração, curva, elevação e ponto de quebra vêm de `packages/app_ui/lib/src/tokens/`. Um valor usado por um só widget, sem token, é uma constante nomeada desse widget.

## Janelas grandes

A partir de 840 pixels, onde cabe um dobrável aberto, cada tela divide o conteúdo em dois painéis, em geral com `TwoPaneSliver`: o resumo ao lado da lista, ou os filtros ao lado do que filtram. Abaixo disso há uma coluna só.

## Formas

`packages/app_ui/lib/src/shapes/m_shape.dart` define as formas polares. Quaisquer duas podem se transformar uma na outra.

## Movimento

As molas estão em `packages/app_ui/lib/src/motion/app_springs.dart`: as espaciais para posição e tamanho, as de efeito para cor e opacidade, cada uma em três velocidades. Os widgets as leem por `Motion`, que entrega uma mudança instantânea quando o movimento está reduzido, pelo ajuste do app ou do sistema.

## Componentes

O catálogo é o que `packages/app_ui/lib/app_ui.dart` exporta. Um componente não sabe nada sobre o app, recebe os textos como parâmetros e tem teste.

## Checklist de uma tela nova

- Cores, raios e durações vêm de tokens.
- No máximo uma superfície herói.
- Todo texto vem dos arquivos de tradução.
- Funciona com animações reduzidas, no tema escuro e com texto grande.
- Alvos de toque com pelo menos 48 por 48.
- Conferida em janela estreita, larga e celular deitado.
- Folhas terminam com `sheetBottomGap`.
