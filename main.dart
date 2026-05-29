final List<Map<String, dynamic>> dadosTarefas = [
  {
    'id': 1,
    'titulo': 'Corrigir bug login',
    'responsavel': 'Ana',
    'status': 'concluida',
    'prioridade': 'alta',
    'valor': 'R\$ 120,00',
    'horas': '2',
  },
  {
    'id': 2,
    'titulo': 'Criar tela de perfil',
    'responsavel': 'Bruno',
    'status': 'em andamento',
    'prioridade': 'media',
    'valor': 'R\$ 250,50',
    'horas': '5',
  },
  {
    'id': 3,
    'titulo': null,
    'responsavel': 'Carla',
    'status': 'pendente',
    'prioridade': 'baixa',
    'valor': 'R\$ 80,00',
    'horas': null,
  },
  {
    'id': 4,
    'titulo': 'Ajustar navegação',
    'responsavel': null,
    'status': 'concluida',
    'prioridade': 'alta',
    'valor': 'R\$ 150,75',
    'horas': '3',
  },
  {
    'id': 5,
    'titulo': 'Revisar regras de negócio',
    'responsavel': 'Daniel',
    'status': 'cancelada',
    'prioridade': 'media',
    'valor': 'R\$ 0,00',
    'horas': '0',
  },
  {
    'id': 6,
    'titulo': 'Implementar validação de dados',
    'responsavel': 'Eduarda',
    'status': 'concluida',
    'prioridade': 'alta',
    'valor': 'R\$ 200,00',
    'horas': '4',
  },
  {
    'id': 7,
    'titulo': 'Organizar documentação',
    'responsavel': 'Felipe',
    'status': 'pendente',
    'prioridade': 'baixa',
    'valor': 'R\$ 90,00',
    'horas': '2',
  }
];

// RF13 - Classe base
// Criamos uma classe mais genérica chamada ItemTrabalho.
// A classe Tarefa vai herdar dela.
class ItemTrabalho {
  int id;
  String titulo;

  ItemTrabalho({
    required this.id,
    required this.titulo,
  });

  void exibirResumo() {
    print('Item $id - $titulo');
  }
}

// RF13 - Classe filha
// A classe Tarefa herda id e titulo da classe ItemTrabalho.
class Tarefa extends ItemTrabalho {
  String responsavel;
  String status;
  String prioridade;
  double valor;
  int horas;

  Tarefa({
    required int id,
    required String titulo,
    required this.responsavel,
    required this.status,
    required this.prioridade,
    required this.valor,
    required this.horas,
  }) : super(
          id: id,
          titulo: titulo,
        );

  // RF01, RF02, RF03, RF04 e RF05
  // Esse factory transforma um Map em um objeto Tarefa.
  factory Tarefa.fromMap(Map<String, dynamic> item) {
    return Tarefa(
      id: item['id'],

      // RF02 - Trata título nulo
      // RF03 - Remove espaços com trim()
      titulo: (item['titulo'] ?? 'Sem título').toString().trim(),

      // RF02 - Trata responsável nulo
      // RF03 - Remove espaços com trim()
      responsavel: (item['responsavel'] ?? 'Não informado').toString().trim(),

      // RF02 - Trata status nulo
      // RF03 - Remove espaços com trim()
      status: (item['status'] ?? 'sem status').toString().trim(),

      // RF02 - Trata prioridade nula
      // RF03 - Remove espaços com trim()
      prioridade: (item['prioridade'] ?? 'sem prioridade').toString().trim(),

      // RF04 - Converte valor monetário para double
      valor: converterValor(item['valor']),

      // RF05 - Converte horas para int
      horas: converterHoras(item['horas']),
    );
  }

  // RF13 - Sobrescrita de método com @override
  @override
  void exibirResumo() {
    print('Tarefa $id - $titulo | Status: $status | Valor: R\$ $valor');
  }
}

// RF04 - Converte texto monetário em número double
double converterValor(dynamic valor) {
  if (valor == null) {
    return 0.0;
  }

  String valorTexto = valor.toString();

  valorTexto = valorTexto.replaceAll('R\$', '');
  valorTexto = valorTexto.replaceAll(' ', '');
  valorTexto = valorTexto.replaceAll(',', '.');

  return double.tryParse(valorTexto) ?? 0.0;
}

// RF05 - Converte horas para número inteiro
int converterHoras(dynamic horas) {
  if (horas == null) {
    return 0;
  }

  return int.tryParse(horas.toString()) ?? 0;
}

// RF14 - Encapsulamento
// O atributo _tarefas é privado por causa do underline _.
// Os dados são acessados por métodos e getters.
class RelatorioTarefas {
  final List<Tarefa> _tarefas;

  RelatorioTarefas(List<Tarefa> tarefas) : _tarefas = tarefas;

  int get quantidadeTotal => _tarefas.length;

  int quantidadePorStatus(String status) {
    return _tarefas.where((tarefa) => tarefa.status == status).length;
  }

  double get valorTotalConcluidas {
    double total = 0.0;

    for (var tarefa in _tarefas) {
      if (tarefa.status == 'concluida') {
        total += tarefa.valor;
      }
    }

    return total;
  }

  double get mediaPendentes {
    var pendentes =
        _tarefas.where((tarefa) => tarefa.status == 'pendente').toList();

    if (pendentes.isEmpty) {
      return 0.0;
    }

    double soma = 0.0;

    for (var tarefa in pendentes) {
      soma += tarefa.valor;
    }

    return soma / pendentes.length;
  }

  int get horasConcluidas {
    int total = 0;

    for (var tarefa in _tarefas) {
      if (tarefa.status == 'concluida') {
        total += tarefa.horas;
      }
    }

    return total;
  }

  Set<String> get statusEncontrados {
    Set<String> status = {};

    for (var tarefa in _tarefas) {
      status.add(tarefa.status);
    }

    return status;
  }
}

void main() {
  // Converte a lista de Map para lista de objetos Tarefa
  List<Tarefa> tarefas =
      dadosTarefas.map((item) => Tarefa.fromMap(item)).toList();

  // RF06 - Exibir todas as tarefas convertidas
  print('Todas as tarefas convertidas:\n');

  for (var tarefa in tarefas) {
    print('ID: ${tarefa.id}');
    print('Título: ${tarefa.titulo}');
    print('Responsável: ${tarefa.responsavel}');
    print('Status: ${tarefa.status}');
    print('Prioridade: ${tarefa.prioridade}');
    print('Valor: R\$ ${tarefa.valor}');
    print('Horas: ${tarefa.horas}');
    print('----------------------------');
  }

  // RF07 - Filtrar tarefas concluídas
  print('\nTarefas concluídas:');

  var tarefasConcluidas =
      tarefas.where((tarefa) => tarefa.status == 'concluida');

  for (var tarefa in tarefasConcluidas) {
    print('- ${tarefa.titulo}');
  }

  // RF08 - Somar valores das tarefas concluídas
  double totalConcluidas = 0.0;

  for (var tarefa in tarefas) {
    if (tarefa.status == 'concluida') {
      totalConcluidas += tarefa.valor;
    }
  }

  print(
    '\nTotal de tarefas concluídas: R\$ ${totalConcluidas.toStringAsFixed(2)}',
  );

  // RF09 - Calcular média das tarefas pendentes
  double somaPendentes = 0.0;
  int quantidadePendentes = 0;

  for (var tarefa in tarefas) {
    if (tarefa.status == 'pendente') {
      somaPendentes += tarefa.valor;
      quantidadePendentes++;
    }
  }

  if (quantidadePendentes > 0) {
    double mediaPendentes = somaPendentes / quantidadePendentes;

    print(
      '\nMédia de valor das tarefas pendentes: R\$ ${mediaPendentes.toStringAsFixed(2)}',
    );
  } else {
    print('\nNão existem tarefas pendentes para calcular média.');
  }

  // RF10 - Calcular total de horas por status
  Map<String, int> horasPorStatus = {};

  for (var tarefa in tarefas) {
    horasPorStatus[tarefa.status] =
        (horasPorStatus[tarefa.status] ?? 0) + tarefa.horas;
  }

  print('\nHoras por status:');

  horasPorStatus.forEach((status, horas) {
    print('$status: $horas horas');
  });

  // RF11 - Identificar tarefas com dados incompletos na lista original
  print('\nTarefas com dados incompletos:');

  for (var item in dadosTarefas) {
    List<String> problemas = [];

    if (item['titulo'] == null || item['titulo'].toString().trim().isEmpty) {
      problemas.add('título ausente');
    }

    if (item['responsavel'] == null ||
        item['responsavel'].toString().trim().isEmpty) {
      problemas.add('responsável ausente');
    }

    if (item['horas'] == null || item['horas'].toString().trim().isEmpty) {
      problemas.add('horas ausentes');
    }

    if (item['status'] == null || item['status'].toString().trim().isEmpty) {
      problemas.add('status vazio');
    }

    if (problemas.isNotEmpty) {
      print('- ID ${item['id']}: ${problemas.join(', ')}');
    }
  }

  // RF12 - Exibir status únicos usando Set///
  Set<String> statusUnicos = {};

  for (var tarefa in tarefas) {
    statusUnicos.add(tarefa.status);
  }

  print('\nStatus encontrados:');

  for (var status in statusUnicos) {
    print(status);
  }

  // RF13 - Exibir resumo usando herança e sobrescrita//a
  print('\nResumo das tarefas:');

  for (var tarefa in tarefas) {
    tarefa.exibirResumo();
  }

  // RF14 - Criar relatório usando classe com encapsulamento
  RelatorioTarefas relatorio = RelatorioTarefas(tarefas);

  // RF15 - Gerar relatório final consolidado///git///
  print('\nRELATÓRIO FINAL DE TAREFAS\n');

  print('Total de tarefas analisadas: ${relatorio.quantidadeTotal}');
  print('Tarefas concluídas: ${relatorio.quantidadePorStatus('concluida')}');
  print('Tarefas pendentes: ${relatorio.quantidadePorStatus('pendente')}');
  print(
      'Tarefas em andamento: ${relatorio.quantidadePorStatus('em andamento')}');
  print('Tarefas canceladas: ${relatorio.quantidadePorStatus('cancelada')}');

  print(
    '\nValor total das concluídas: R\$ ${relatorio.valorTotalConcluidas.toStringAsFixed(2)}',
  );

  print(
    'Média de valor das pendentes: R\$ ${relatorio.mediaPendentes.toStringAsFixed(2)}',
  );

  print('Total de horas concluídas: ${relatorio.horasConcluidas}');

  print('\nStatus encontrados:');
  for (var status in relatorio.statusEncontrados) {
    print(status);
  }

  print('\nTarefas com dados incompletos:');
  for (var item in dadosTarefas) {
    if (item['titulo'] == null) {
      print('ID ${item['id']} - Sem título');
    }

    if (item['responsavel'] == null) {
      print('ID ${item['id']} - ${item['titulo']}');
    }
  }
}