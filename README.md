# Sistema Solar com Planetas e Luas

## Etapa 2 — Fluxo de atualização (update)

- O `theta` de cada objeto é incrementado por `orbitspeed` a cada frame dentro de `update()`, produzindo o movimento orbital contínuo.
- No Planet, `orbitspeed` é calculado por `1.5 / distance`, resultando em valores positivos pequenos (~0.006 a ~0.017). Planetas mais próximos orbitam mais rápido, sempre no sentido horário.
- No Moon, `orbitspeed` varia de -0.07 a 0.05, valores positivos fazem a lua orbitar no sentido horário, e negativos no sentido anti-horário (luas de índice ímpar têm velocidade invertida). Por isso luas podem girar em direções opostas.
- O `update()` do Planet percorre o array `moons[]` e chama `update()` de cada lua, propagando a atualização pela hierarquia sem misturar estados.
- A posição visual é calculada em `display()` via `rotate(theta)` + `translate(distance, 0)`, sem coordenadas x/y explícitas, a matriz de transformação cuida de tudo.

## Etapa 4 — Relatório

Usamos o `pushMatrix()`/`popMatrix()` em três pontos: no `draw()` para isolar a translação do sol ao centro da tela, no `display()` de Planet para que a rotação/translação de um planeta não afete os outros, e no `display()` de Moon para cada lua orbitar de forma independente. Sem esses pares, as transformações se acumulariam e cada objeto deslocaria o referencial do próximo.

Se invertêssemos o `rotate()` e o `translate()` no planeta, ele seria primeiro movido `distance` pixels à direita e depois giraria em torno desse ponto, não orbitaria o sol, ficaria parado girando sobre o próprio eixo a uma distância fixa.

A independência das órbitas é garantida pela composição, cada `Planet` tem seu próprio `theta` e seu array de `Moons` com ângulos separados, e os pares `pushMatrix()`/`popMatrix()` aninhados salvam e restauram a matriz de cada nível, impedindo interferência entre planetas ou entre luas de um mesmo planeta.


### Nomes

- Wendel Gustavo Fillmann
- Igor Eduardo