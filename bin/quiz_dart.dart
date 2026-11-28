import 'package:quiz_dart/quiz_dart.dart' as quiz_dart; // Importa o pacote quiz_dart que contém a função obterPerguntas() para carregar as perguntas do quiz mas chama o pacote de quiz_dart para evitar conflito de nomes (teste mesmo )

import 'dart:io'; // Importa a biblioteca dart:io para permitir a leitura de entrada do usuário e escrita no terminal

void main() {
  print('-------------------------------------');
  print('|        QUIZ - DESAFIO 2 DART       |');
  print('-------------------------------------');

  stdout.write('Qual é o seu nome, jogador(a)?\n(Aperte Enter caso não queira informar):  ');
  String? nome = stdin.readLineSync();

  if (nome == null || nome.trim().isEmpty) {
    nome = 'Anonimo(a)';
  } else {
    nome = nome.trim();
  }

  print('\nObrigado(a), $nome por está participando do quiz seja muito bem-vindo(a).\nO tema envolve o aprendizado de Dart. Vamos começar!\n');
  
  bool jogarNovamente = true;
  // Laço principal do jogo que permite repetir o quiz caso o jogador(a) queira jogar novamente.
  while(jogarNovamente){ 
      
    // Obtém as perguntas do quiz sendo que cada pergunta é um Map contendo a pergunta, alternativas e a resposta correta
    final perguntas =  quiz_dart.obterPerguntas(); //chama a função com o prefixo quiz_dart. sla o que mais pode ter dentro
    perguntas.shuffle(); // Embaralha a lista de perguntas para que a ordem seja diferente a cada execução do quiz
    int acertos = 0;
    
    print('Total de perguntas carregadas: ${perguntas.length}\n');

    // Exibe cada pergunta e suas alternativas por um laço for
    for (var item in perguntas) {
      print('------------------------------------');
      print(item['pergunta']);

      // Mostra cada alternativa (A, B, C, D)
      Map alternativas = item['alternativas'];
      alternativas.forEach((letra, texto) {
        print('  $letra) $texto');
      });
    
      // Le e valida a resposta do jogador
      String resposta = '';
      while (true) {
        stdout.write('Sua resposta é qual dentre as alternativas?\n');
        String? entrada = stdin.readLineSync(); // Lê a entrada do usuário resposta = entrada?.trim().toUpperCase() ?? ''; // Converte a resposta para maiúscula de forma a padronizar a validação

        if (entrada != null) {
          resposta = entrada.trim().toUpperCase(); // Converte a resposta para maiúscula de forma a padronizar a validação
          if (['A', 'B', 'C', 'D'].contains(resposta)) { // Valida se a resposta está entre as alternativas válidas
            break;
          }
        }
        print('Opção inválida!\nDigite apenas as letras dadas a,b,c ou d || A, B, C ou D.');
      }
      //Compara com o gabarito e atualiza o placar
      if (resposta == item['correta']) {
        print('Resposta certa!\n');
        acertos++;
      } else {
        print('Não foi dessa vez... \nA resposta correta era ${item['correta']}.\n');
      }
    }


    // Placar final (fora do for) porque o laço já terminou e o jogador(a) respondeu todas as perguntas
    // Mensagem final variando conforme o desempenho
    String mensagemDesempenho;
    if (acertos == perguntas.length) {
      mensagemDesempenho = 'Gabaritou! Dominio total dos fundamentos de Dart!';
    }else if (acertos >= 3) {
      mensagemDesempenho = 'Muito bom! Voce mandou bem e esta no caminho certo.';
    }else {
      mensagemDesempenho = 'Boa tentativa! Vale revisar os conceitos e tentar de novo.';
    }
    
    print('====================================');
    print('  ===============================   ');
    print('     =========================      ');
    print('       ====================         ');
    print('            ===========             ');
    print('            FIM DE JOGO             '); 
    print('------------------------------------');
    print('            PLACAR FINAL            ');
    print('------------------------------------');
    print('Jogador(a): $nome');
    print('Pontuação: $acertos de ${perguntas.length} acerto(s).');
    print('Desempenho: $mensagemDesempenho');

    //Extra do desafio: opcao de jogar novamente repetindo infinitamente o quiz caso o jogador(a) queira.
    while (true) {
      stdout.write('Deseja jogar novamente? (S/N): ');
      String? repetir = stdin.readLineSync();

      if (repetir != null) {
        String escolha = repetir.trim().toUpperCase();
        if (escolha == 'S' || escolha == 'SIM') {
          jogarNovamente = true;
          print('');
          break;
        } else if (escolha == 'N' || escolha == 'NAO' || escolha == 'NÃO') {
          jogarNovamente = false;
          break;
        }
      }
      print('Digite S para sim ou N para nao.');
    }  

  }

print('\nObrigado por jogar, $nome! Ate a proxima.'); //mensagem final para o jogador(a) ao encerrar o quiz. fora do lop.











}
