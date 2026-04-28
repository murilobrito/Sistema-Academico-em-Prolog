# Sistema-Academico-em-Prolog

Projeto desenvolvido em Prolog para simular um sistema acadêmico com gerenciamento de cursos, matérias, alunos e históricos escolares. O sistema permite verificar a conclusão de cursos, identificar disciplinas pendentes, listar matérias extracurriculares e calcular o progresso acadêmico dos alunos.

---

## Diário de Bordo

- **15/04/2026** – Revisão e estudo de conceitos fundamentais de Prolog, incluindo functors, listas e estruturação de fatos e regras. *(Hugo, Murilo)*
- **16/04/2026** – Análise do enunciado, planejamento da estrutura lógica do sistema e desenvolvimento inicial da lógica do predicado `concluiu()`. *(Hugo, Murilo)*
- **22/04/2026** – Implementação, testes e finalização do Item 1: verificação de conclusão de curso. *(Murilo - 19h às 21h)*
- **25/04/2026** – Desenvolvimento, testes e conclusão do Item 2: identificação de matérias pendentes para conclusão do curso. *(Murilo - 19h às 21h)*
- **26/04/2026** – Desenvolvimento do Item 3: criação da lógica para identificar matérias extracurriculares a partir do histórico do aluno, incluindo filtragem de disciplinas aprovadas e comparação com o currículo do curso. *(Hugo – 15:30 às 21:00)*
- **27/04/2026** – Implementação e testes do Item 4: cálculo do percentual de progresso do aluno no curso com base nas disciplinas obrigatórias cumpridas. Ajustes finais para padronização do código utilizando o predicado existe/2 e revisão da integração entre os itens. *(Hugo – 20:30 às 22:30)*

---

# Relato

### Murilo:
Durante o desenvolvimento do projeto, minha principal dificuldade foi compreender melhor a lógica do Prolog, por ser uma linguagem de programação bastante diferente das linguagens tradicionais com as quais eu já tinha mais familiaridade. Inicialmente, consegui entender exercícios mais simples, mas para esta atividade foi necessário expandir minha visão sobre programação lógica, aprofundando o uso de recursão, manipulação de listas, functors e criação manual de regras para resolver problemas mais complexos. Esse processo exigiu maior adaptação, estudo e prática, contribuindo significativamente para meu aprendizado na linguagem.
### Hugo:
Durante o desenvolvimento dos Itens 3 e 4, a principal dificuldade encontrada foi a manipulação de listas sem a utilização do predicado pronto member/2, que normalmente simplifica verificações de pertencimento. Como o uso desse predicado não era permitido, foi necessário adaptar a lógica utilizando o predicado existe/2, desenvolvido no Item 1.

Inicialmente, havia sido criada uma versão própria chamada pertence/2, porém isso gerava inconsistência no padrão do projeto, já que outro predicado equivalente já existia. A solução adotada foi refatorar o código para reutilizar o existe/2, mantendo a lógica original, mas garantindo maior organização e padronização entre os itens do trabalho.

Outra dificuldade foi garantir que apenas as matérias realmente aprovadas fossem consideradas no cálculo e na filtragem das disciplinas extracurriculares, exigindo cuidado na validação das condições de nota e frequência.

# Conclusão

O desenvolvimento deste trabalho permitiu aprofundar o entendimento sobre programação lógica utilizando Prolog, especialmente no uso de recursão e manipulação de listas. Foi possível compreender como estruturar um sistema baseado em fatos e regras, simulando um cenário de controle acadêmico.

Além disso, a atividade reforçou a importância da padronização de código e reaproveitamento de predicados já existentes, como no caso da substituição do member/2 pelo existe/2. Também evidenciou a necessidade de planejamento lógico antes da implementação, já que pequenas decisões impactam diretamente na clareza e funcionamento do sistema.

Por fim, o trabalho contribuiu para o desenvolvimento do raciocínio lógico e da capacidade de resolver problemas de forma estruturada, aspectos fundamentais na área de Engenharia de Software.
