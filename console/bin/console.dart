import 'dart:io';
import 'package:console/Aluno.dart';
import 'package:console/Professor.dart';
import 'package:console/Coordenador.dart';
import 'package:console/Disciplina.dart';
import 'package:console/data.dart';

void inicializarSistema() {
  alunos.add(Aluno("Mariana Silva Santos", 20, 2024001, "Engenharia de Software"));
  alunos.add(Aluno("Rafael Oliveira Costa", 22, 2024002, "Ciência da Computação"));
  alunos.add(Aluno("Ana Beatriz Lima", 19, 2024003, "Sistemas de Informação"));
  alunos.add(Aluno("João Pedro Almeida", 21, 2024004, "Engenharia de Software"));
  alunos.add(Aluno("Larissa Fernandes", 20, 2024005, "Análise e Desenvolvimento"));
  
  alunos[0].notas.addAll([8.5, 9.0, 7.8, 8.9]);
  alunos[1].notas.addAll([7.2, 8.3, 9.1, 7.7]);
  alunos[2].notas.addAll([9.5, 8.8, 9.2, 9.0]);
  alunos[3].notas.addAll([6.5, 7.8, 8.0, 7.3]);
  alunos[4].notas.addAll([8.0, 8.5, 7.9, 8.2]);
  
  disciplinas.add(Disciplina("Programação Orientada a Objetos", 80));
  disciplinas.add(Disciplina("Banco de Dados", 60));
  disciplinas.add(Disciplina("Engenharia de Software", 80));
  disciplinas.add(Disciplina("Algoritmos e Estrutura de Dados", 80));
  disciplinas.add(Disciplina("Matemática Discreta", 60));
  
  professores.add(Professor("Dr. Carlos Eduardo", 45, 1001, [disciplinas[0]]));
  professores.add(Professor("Profa. Fernanda Rocha", 38, 1002, [disciplinas[1]]));
  professores.add(Professor("Prof. Roberto Silva", 42, 1003, [disciplinas[2], disciplinas[4]]));
  professores.add(Professor("Prof. Ana Clara", 35, 1004, [disciplinas[3]]));
  
  print("Sistema Escolar - Dados inicializados com sucesso!");
  print("${alunos.length} alunos cadastrados");
  print("${professores.length} professores cadastrados");
  print("${disciplinas.length} disciplinas disponíveis");
}

void alunoMenu() {
  if (alunos.isEmpty) {
    print("Nenhum aluno cadastrado.");
    return;
  }
  print("Digite sua matrícula:");
  var matriculaInput = stdin.readLineSync();
  var matricula = int.tryParse(matriculaInput ?? '');

  Aluno? aluno;
  try {
    aluno = alunos.firstWhere((a) => a.matricula == matricula);
  } catch (e) {
    print("Aluno não encontrado! Verifique sua matrícula.");
    return;
  }

  print("\nOlá, ${aluno.nome}!");

  while (true) {
    print("\n--- ÁREA DO ESTUDANTE ---");
    print("1. Calcular Média Geral");
    print("2. Ver Histórico Escolar");
    print("3. Status Acadêmico");
    print("4. Informações do Estudante");
    print("5. Disciplinas Matriculadas");
    print("0. Voltar ao Menu Principal");
    var opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        if (aluno.notas.isNotEmpty) {
          var media = aluno.notas.reduce((a, b) => a + b) / aluno.notas.length;
          print("\n--- CÁLCULO DE MÉDIA ---");
          print("Sua média geral é: ${media.toStringAsFixed(2)}");
          if (media >= 7.0) {
            print("Excelente! Status: Aprovado!");
          } else if (media >= 5.0) {
            print("Atenção! Status: Em recuperação.");
          } else {
            print("Situação crítica! Status: Reprovado.");
          }
        } else {
          print("Sem notas para calcular a média.");
        }
        break;

      case '2':
        print("\n--- HISTÓRICO ESCOLAR ---");
        if (aluno.notas.isNotEmpty) {
          print("Suas notas registradas:");
          for (int i = 0; i < aluno.notas.length; i++) {
            print("   Avaliação ${i + 1}: ${aluno.notas[i].toStringAsFixed(1)}");
          }
          var media = aluno.notas.reduce((a, b) => a + b) / aluno.notas.length;
          print("Média atual: ${media.toStringAsFixed(2)}");
        } else {
          print("Nenhuma nota registrada ainda.");
        }
        break;

      case '3':
        print("\n--- STATUS ACADÊMICO ---");
        if (aluno.notas.isNotEmpty) {
          var media = aluno.notas.reduce((a, b) => a + b) / aluno.notas.length;
          print("Média atual: ${media.toStringAsFixed(2)}");
          print("Total de avaliações: ${aluno.notas.length}");
          
          var maiorNota = aluno.notas.reduce((a, b) => a > b ? a : b);
          var menorNota = aluno.notas.reduce((a, b) => a < b ? a : b);
          
          print("Maior nota: ${maiorNota.toStringAsFixed(1)}");
          print("Menor nota: ${menorNota.toStringAsFixed(1)}");
        }
        break;

      case '4':
        print("\n--- INFORMAÇÕES DO ESTUDANTE ---");
        print("Nome: ${aluno.nome}");
        print("Idade: ${aluno.idade} anos");
        print("Matrícula: ${aluno.matricula}");
        print("Curso: ${aluno.curso}");
        break;

      case '5':
        print("\n--- DISCIPLINAS MATRICULADAS ---");
        if (disciplinas.isNotEmpty) {
          for (var disciplina in disciplinas) {
            print(" - ${disciplina.nome}");
          }
        } else {
          print("Nenhuma disciplina cadastrada.");
        }
        break;

      case '0':
        return perfil();

      default:
        print("Opção inválida. Tente novamente.");
    }
  }
}

void professorMenu() {
  if (professores.isEmpty) {
    print("Nenhum professor cadastrado!");
    return;
  }

  print("Digite sua matrícula de professor:");
  var matriculaInput = stdin.readLineSync();
  var matricula = int.tryParse(matriculaInput ?? '');

  Professor? professor;
  try {
    professor = professores.firstWhere((p) => p.matricula == matricula);
  } catch (e) {
    print("Professor não encontrado! Verifique sua matrícula.");
    return;
  }

  print("\nOlá, Prof. ${professor.nome}!");

  while (true) {
    print("\n--- ÁREA DO PROFESSOR ---");
    print("1. Ver Alunos do Sistema");
    print("2. Lançar Notas");
    print("3. Minhas Disciplinas");
    print("4. Meus Dados Profissionais");
    print("0. Voltar ao Menu Principal");
    print("");
    print("Digite sua opção:");

    var opcao = stdin.readLineSync();
    switch (opcao) {
      case '1':
        mostrarAlunosParaProfessor();
        break;
      case '2':
        professor.lancarNotas();
        break;
      case '3':
        professor.visualizarDisciplinas();
        break;
      case '4':
        professor.visualizarMeusDados();
        break;
      case '0':
        return;
      default:
        print("Opção inválida. Tente novamente.");
    }
  }
}

void mostrarAlunosParaProfessor() {
  print("\n--- ALUNOS CADASTRADOS ---");
  if (alunos.isEmpty) {
    print("Nenhum aluno cadastrado no sistema.");
    return;
  }
  
  for (var aluno in alunos) {
    var media = aluno.notas.isNotEmpty 
        ? aluno.notas.reduce((a, b) => a + b) / aluno.notas.length 
        : 0.0;
    
    String status = media >= 7.0 ? "Aprovado" : 
                   media >= 5.0 ? "Recuperação" : "Reprovado";
    
    print("${aluno.matricula} - ${aluno.nome}");
    print("   Curso: ${aluno.curso}");
    print("   Média: ${media.toStringAsFixed(2)} - $status");
    print("");
  }
  
  print("Pressione ENTER para continuar...");
  stdin.readLineSync();
}

void mostrarBanner() {
  print("*******************************************");
  print("           SISTEMA ESCOLAR");
  print("     Gestão Educacional Inteligente");
  print("*******************************************");
  print("");
}

void perfil() {
  while (true) {
    mostrarBanner();
    print("Selecione seu perfil de acesso:");
    print("");
    print("1. Aluno - Acesso ao portal estudantil");
    print("2. Professor - Gestão acadêmica");
    print("3. Coordenador - Administração geral");
    print("4. Listar todos os usuários");
    print("5. Sobre o sistema");
    print("0. Sair do sistema");
    print("");
    print("Digite sua opção:");

    var opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        alunoMenu();
        break;
      case '2':
        professorMenu();
        break;
      case '3':
        var coord = Coordenador();
        coord.coordenador();
        break;
      case '4':
        listarTodosUsuarios();
        break;
      case '5':
        mostrarSobreSistema();
        break;
      case '0':
        print("Obrigado por usar o Sistema Escolar!");
        print("Até a próxima!");
        return;
      default:
        print("Opção inválida. Tente novamente.");
    }
  }
}

void listarTodosUsuarios() {
  print("\n--- USUÁRIOS CADASTRADOS ---");
  
  print("\nALUNOS (${alunos.length}):");
  for (var aluno in alunos) {
    print("   ${aluno.matricula} - ${aluno.nome} (${aluno.curso})");
  }
  
  print("\nPROFESSORES (${professores.length}):");
  for (var professor in professores) {
    print("   ${professor.matricula} - ${professor.nome}");
  }
  
  print("\nDISCIPLINAS (${disciplinas.length}):");
  for (var disciplina in disciplinas) {
    print("   ${disciplina.nome} (${disciplina.cargaHoraria}h)");
  }
  
  print("\nPressione ENTER para continuar...");
  stdin.readLineSync();
}

void mostrarSobreSistema() {
  print("\n--- SOBRE O SISTEMA ESCOLAR ---");
  print("Sistema de Gestão Acadêmica desenvolvido para facilitar");
  print("o gerenciamento educacional de instituições de ensino.");
  print("");
  print("Funcionalidades:");
  print("   - Portal do Aluno com boletim e notas");
  print("   - Gestão de professores e disciplinas");
  print("   - Coordenação acadêmica");
  print("   - Cálculo automático de médias");
  print("");
  print("Desenvolvido com Dart/Flutter");
  print("Versão 2.0 - Outubro 2025");
  print("");
  print("Pressione ENTER para voltar...");
  stdin.readLineSync();
}

void main() {
  inicializarSistema();
  
  print("");
  print("Carregando sistema...");
  
  for (int i = 0; i < 3; i++) {
    stdout.write(".");
    sleep(Duration(milliseconds: 500));
  }
  
  print("\nSistema carregado com sucesso!\n");
  
  perfil();
}
