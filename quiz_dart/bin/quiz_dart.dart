import 'package:quiz_dart/quiz_dart.dart' as quiz_dart;

import 'dart:io';

void main() {
  print('====================================');
  print('        QUIZ - DESAFIO 2 DART       ');
  print('====================================');

  stdout.write('Qual é o seu nome, jogador(a)? ');
  String? nome = stdin.readLineSync();

  if (nome == null || nome.trim().isEmpty) {
    nome = 'Jogador(a)';
  } else {
    nome = nome.trim();
  }

  print('\nShow, $nome! Seja muito bem-vindo(a). Vamos começar!\n');
  final perguntas =  quiz_dart.obterPerguntas();
  print('Total carregado: ${perguntas.length}');
  print('Primeira pergunta: ${perguntas[0]['pergunta']}');
  
}
