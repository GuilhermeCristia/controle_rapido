# Controle Rápido

Aplicativo móvel em **Flutter** para registrar despesas do dia a dia de forma rápida. Os dados ficam salvos no próprio celular com **Hive**, então o app funciona 100% offline.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white) ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white) ![Hive](https://img.shields.io/badge/Hive-banco_local-FFB300?style=flat-square) ![Provider](https://img.shields.io/badge/Provider-estado-4CAF50?style=flat-square)

## Funcionalidades

- Cadastro de despesa com descrição, valor e categoria (Alimentação, Transporte, Lazer ou Outros)
- Lista de despesas ordenada da mais recente para a mais antiga
- Card com o total gasto, formatado em reais
- Exclusão de uma despesa ou de todas de uma vez
- Armazenamento local e persistente com Hive

## Tecnologias

| Item | Uso |
| --- | --- |
| Flutter / Dart | Interface e lógica do app |
| Provider | Gerenciamento de estado |
| Hive + hive_generator | Banco NoSQL local e adaptadores gerados |
| intl | Formatação de moeda e datas |
| uuid | Identificador único de cada despesa |

## Estrutura

```
lib/
├── models/       # Expense e Category (com anotações do Hive)
├── providers/    # ExpenseProvider: adicionar, listar, excluir e somar despesas
├── screens/      # Tela principal
├── widgets/      # Formulário de nova despesa e item da lista
└── main.dart     # Inicializa o Hive e o Provider
```

## Como executar

```bash
flutter pub get
dart run build_runner build   # gera os adaptadores do Hive (expense.g.dart)
flutter run
```

## Autor

Guilherme Cristian · [LinkedIn](https://www.linkedin.com/in/guilherme-cristian01/) · [GitHub](https://github.com/GuilhermeCristia)
