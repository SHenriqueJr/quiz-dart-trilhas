# Quiz Dart — Desafio 2 (Trilhas 3ª Edição)

Projeto desenvolvido para o **2º Desafio da Trilha de Desenvolvimento Mobile** (Programa Trilhas — 3ª Edição), consistindo em um jogo interativo de perguntas e respostas executado no terminal utilizando a linguagem Dart.

## Integrantes e Trilha
- **Integrante(s):** Sergio Henrique Lopes Avis Junior
- **Trilha:** Desenvolvimento Mobile — Trilhas 3ª Edição

## Apresentação do Quiz e Tema
- **Tema escolhido:** Fundamentos da linguagem Dart.
- **Funcionamento:** ao iniciar, o programa solicita o nome do(a) jogador(a) (assumindo `Anonimo(a)` caso fique em branco), apresenta 5 perguntas de múltipla escolha (`A`, `B`, `C` e `D`) utilizando lista e laço `for`, aceita respostas em letras maiúsculas ou minúsculas, valida entradas inválidas ou vazias, informa imediatamente se a resposta está certa ou qual era a alternativa correta em caso de erro, contabiliza os acertos e exibe uma mensagem final personalizada conforme o desempenho.

## Uso de Inteligência Artificial (IA)
- **Como ajudou**: auxiliou na organização da lógica do loop principal em Dart, na validação das entradas no terminal (stdin.readLineSync()), na sugestão de funcionalidades extras (embaralhar perguntas e jogar novamente), na revisão das questões introdutórias e na resolução de dúvidas com comandos do Git.

- **O que foi adaptado**: ajustamos a estrutura das funções e mensagens exibidas no console, simplificamos as perguntas para um nível introdutório mais direto e mantivemos o escopo focado nas funcionalidades testadas no projeto.

- **Como verificamos o resultado**: executamos o jogo diversas vezes com dart run testando nomes preenchidos e vazios, respostas em maiúsculo e minúsculo, entradas inválidas ou vazias, cálculo correto da pontuação, mensagens finais por faixa de desempenho e repetição de partidas com perguntas embaralhadas.

### Exemplo de pergunta do quiz
> **1. Qual função inicia a execução de todo programa em Dart?**
> - A) `start()`
> - B) `main()` *(correta)*
> - C) `run()`
> - D) `init()`

## Funcionalidades extras implementadas
- **Embaralhamento das perguntas:** a ordem das 5 questões é embaralhada a cada partida usando `shuffle()`.
- **Jogar novamente:** ao final da rodada, o jogador pode escolher iniciar uma nova partida (`S/N`) sem precisar reiniciar o programa.

## Estrutura do projeto
- `bin/quiz_dart.dart`: ponto de entrada da aplicação, controle do loop principal, leitura de entradas do usuário, validação das respostas e exibição do placar e mensagem de desempenho.
- `lib/quiz_dart.dart`: função `obterPerguntas()`, responsável por armazenar e retornar a lista de perguntas, alternativas e respostas corretas.

## Como executar
No terminal, dentro da pasta `quiz_dart`, execute:

```bash
dart run
