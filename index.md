---
pagetitle: "TCC - Complexidade Textual como Critério de Curriculum Learning"
description-meta: "TCC (BCC IME-USP, 2026): complexidade textual baseada em compressão como critério de curriculum learning no fine-tuning do BERTimbau para inferência textual em português (ASSIN 2)."
---

# Complexidade Textual como Critério de _Curriculum Learning_ no _Fine-Tuning_ de Modelos de Linguagem para Inferência Textual em Português

::: {.downloads}
[**Monografia**<span>PDF</span>](arquivos/monografia.pdf)
[**Pôster**<span>PDF</span>](arquivos/poster.pdf)
[**Apresentação**<span>PDF</span>](arquivos/apresentacao.pdf)
[**Código**<span>GitHub</span>](https://github.com/HiperDev42/CurriculumLearning)
:::

## Resumo

O _curriculum learning_ propõe apresentar os exemplos de treino a um modelo em ordem crescente de dificuldade, com a expectativa de acelerar a convergência e melhorar a generalização. Este trabalho investiga se essa ideia, com a dificuldade estimada por métricas de complexidade textual baseadas em compressão, torna mais eficiente o _fine-tuning_ de um modelo de linguagem para a inferência textual em português e leva a um modelo melhor. Quatro métricas, de natureza morfológica, sintática e pragmática, foram usadas para dividir os pares de treino do ASSIN 2 em três níveis, e o BERTimbau foi treinado com um currículo por estágios para cada métrica. Os currículos foram comparados com o treinamento sem currículo e com dois controles, um com níveis sorteados e outro que ordena os pares apenas pelo comprimento, com cinco sementes por método e comparação pareada. Nenhum currículo melhorou a acurácia no teste: o maior ganho, de 0,27 ponto percentual, não foi significativo. Os currículos atrasaram a convergência em 5,6 a 8,4 épocas, e o ganho de cerca de 1 ponto percentual em ROC-AUC de duas métricas apareceu também no controle com níveis sorteados, o que o atribui ao esquema por estágios, e não à ordenação. Os níveis só corresponderam à dificuldade para o modelo na medida em que acompanham o comprimento dos pares, e a análise de erros mostrou que a dificuldade está na relação entre premissa e hipótese, e não na complexidade de cada sentença. Conclui-se que, no _fine-tuning_ de um modelo pré-treinado em uma tarefa que converge em poucas épocas, um currículo por estágios baseado em complexidade textual não traz ganho e custa épocas de treino, e que a medida de dificuldade precisaria refletir o que é difícil para o modelo.

**Palavras-chave:** _curriculum learning_, complexidade textual, modelos de linguagem, _fine-tuning_, inferência textual.

<details>
<summary>Abstract (English)</summary>

Curriculum learning proposes presenting training examples to a model in increasing order of difficulty, with the expectation of faster convergence and better generalization. This work investigates whether this idea, with difficulty estimated by compression-based textual complexity metrics, makes the fine-tuning of a language model for natural language inference in Portuguese more efficient and leads to a better model. Four metrics, covering morphological, syntactic and pragmatic complexity, were used to split the ASSIN 2 training pairs into three levels, and BERTimbau was trained with a staged curriculum for each metric. The curricula were compared with standard training and with two controls, one with randomly drawn levels and one that orders the pairs by length only, with five seeds per method and paired comparisons. No curriculum improved test accuracy: the largest gain, of 0.27 percentage points, was not significant. The curricula delayed convergence by 5.6 to 8.4 epochs, and the gain of about 1 percentage point in ROC-AUC obtained by two metrics also appeared in the random-levels control, which attributes it to the staged schedule rather than to the ordering. The levels matched the difficulty for the model only insofar as they follow the length of the pairs, and the error analysis showed that difficulty lies in the relation between premise and hypothesis rather than in the complexity of each sentence. We conclude that, when fine-tuning a pre-trained model on a task that converges in a few epochs, a staged curriculum based on textual complexity brings no gain and costs training epochs, and that the difficulty measure would need to reflect what is hard for the model.

</details>

## Questões de pesquisa

- **QP1 (desempenho final):** o _fine-tuning_ com um currículo baseado em complexidade textual leva a um modelo melhor no teste, em acurácia e em ROC-AUC?
- **QP2 (eficiência):** o currículo faz o modelo atingir o mesmo desempenho na validação em menos épocas?
- **QP3 (correspondência da dificuldade):** os níveis definidos pelas métricas correspondem à dificuldade que o modelo de fato encontra?

## Método

- **Tarefa:** inferência textual (a premissa implica a hipótese?) no ASSIN 2: 6.500 pares de treino, 500 de validação e 2.448 de teste.
- **Modelo:** BERTimbau base (`neuralmind/bert-base-portuguese-cased`).
- **Dificuldade:** quatro métricas de complexidade baseadas em compressão (morfológica por deleção e por substituição, sintática, pragmática), calculadas sobre grupos de 250 pares e usadas para dividir o treino em três níveis.
- **Currículo:** três estágios de cinco épocas (nível 0; níveis 0–1; todos).
- **Comparação:** sete métodos (sem currículo, quatro currículos e dois controles: níveis sorteados e ordem só por comprimento) × cinco sementes, com comparação pareada por semente.

## Resultados

| Método | Acurácia | ROC-AUC | Época até 0,95 na validação |
|---|:-:|:-:|:-:|
| Sem currículo (_baseline_) | 0,889 ± 0,007 | 0,927 ± 0,003 | 3,6 |
| Sintática (deleção) | 0,892 ± 0,007 | 0,936 ± 0,005 | 12,0 |
| Pragmática (deleção) | 0,887 ± 0,008 | 0,942 ± 0,006 | 10,4 |
| Morfológica (deleção) | 0,885 ± 0,009 | 0,929 ± 0,005 | 11,4 |
| Morfológica (substituição) | 0,881 ± 0,009 | 0,917 ± 0,005 | 11,0 |
| Controle: grupos aleatórios | 0,888 ± 0,007 | 0,938 ± 0,005 | 9,2 |
| Controle: só comprimento | 0,882 ± 0,004 | 0,910 ± 0,007 | 11,0 |

Teste; média ± desvio-padrão em cinco sementes.

- Nenhum currículo melhorou a acurácia de forma significativa.
- O ganho em ROC-AUC aparece também no controle com níveis sorteados: vem do treino em estágios, e não da ordenação por complexidade.
- Os currículos atrasaram a convergência, principalmente por treinar com um terço dos dados no início.
- Os níveis só refletem a dificuldade para o modelo pelo comprimento dos pares; os erros se concentram na relação entre premissa e hipótese (antônimos, conhecimento de mundo, negação).

## Histórico

A [proposta de trabalho](proposta.html), de abril de 2026, previa avaliar currículos no treinamento de modelos de linguagem com perplexidade. Ao longo do trabalho, o escopo foi redefinido para o _fine-tuning_ em inferência textual, com os controles descritos acima.
