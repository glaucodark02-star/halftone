# Halftone

Editor de arte para impressão DTF que roda 100% no seu computador.
Sem upload, sem conta, sem internet: a sua arte nunca sai do PC.
Um único arquivo HTML, leve (menos de 60 KB), em português e pensado
para quem está começando.

## O que ele faz

Fluxo guiado em 4 passos grandes: **Arte → Melhorar/Vetorizar →
Halftone → Imprimir**.

- **Knockout da cor da camisa** — remove fundo preto/branco/cor
  escolhida com tolerância, suavidade e desmistura anti-halo.
- **Halftone de verdade** — formas de ponto (redondo, losango,
  elipse, linha, quadrado), LPI 25/35/45, ângulo 22,5°, ponto
  mínimo de 0,3 mm, motor FM (Floyd–Steinberg) e presets prontos
  (foto/degradê, logo/texto, toque macio, vintage).
- **Vetorização** — logo e texto viram SVG limpo, com controle de
  cores e suavização de curvas.
- **Melhorar arte fraca** — ampliar 2–4x, limpar ruído de JPEG,
  realçar bordas, auto-níveis, brilho/contraste/saturação.
- **Editor** — tamanho em cm (até 34×34, prensa plana comum),
  girar, espelhar para DTF/sublimação, recortar, texto simples e
  texto curvado.
- **Ferramentas de produção** — gang sheet aproveitando a largura
  do filme, mockup na camisa, base branca (underbase) com recuo de
  borda, distress/vintage, paleta de cores da arte, separação de
  cores em PNG por cor, tira de teste imprimível e lote de artes.
- **Salvar projeto** `.halftone` e reabrir depois, com desfazer/
  refazer (Ctrl+Z).
- **Saída conferida** — PNG transparente 300 DPI (DPI gravado no
  arquivo), SVG, PDF no tamanho físico exato e checagem final
  "pronto pra imprimir" ou o que falta corrigir.

## Como usar

### Jeito rápido (qualquer sistema)

Baixe o `index.html` e abra no navegador. Pronto. Funciona offline.

### Instalar no Windows (atalho na Área de Trabalho)

1. Baixe o repositório (Code → Download ZIP) e extraia.
2. Abra a pasta `windows` e clique duas vezes em `INSTALAR.bat`.
3. Ele cria atalhos na Área de Trabalho e no Menu Iniciar, abrindo
   em janela própria pelo Edge que já vem no Windows. Não pede
   senha de administrador e não acessa a internet.
4. Para remover, use `desinstalar.bat` na mesma pasta.

## Limites honestos

- Não gera canal branco/TIFF de RIP: o RIP de quem imprime faz o
  branco a partir do PNG, como nos programas do mercado. A base
  branca exportada serve de referência/máscara.
- Vetorização transforma degradê em cor chapada e simplifica
  detalhe fino. Logo oficial continua sendo o arquivo aprovado.
- Ampliar não inventa detalhe que a arte não tem.
- Ponto fino depende de impressora, filme e pó: imprima a tira de
  teste antes da tiragem.

## Tecnologia

HTML/CSS/JavaScript puro, sem biblioteca externa, sem build.
Implementação original (clean-room) a partir do estudo do
comportamento de ferramentas de halftone DTF do mercado.

## Licença

MIT — veja [LICENSE](LICENSE).
