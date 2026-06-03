
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../models/transaction_model.dart';
import '../../../../providers/transaction_provider.dart';

class AddTransactionSheet extends StatefulWidget {

  final TransactionModel? transaction;

  final int? index;

  const AddTransactionSheet({
    super.key,
    this.transaction,
    this.index,
  });

  @override
  State<AddTransactionSheet> createState() =>
      _AddTransactionSheetState();
}

class _AddTransactionSheetState
    extends State<AddTransactionSheet> {

  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();

  final valueController = TextEditingController();

  String category = 'Alimentação';

  String type = 'Entrada';

  @override
  void initState() {

    super.initState();

    if (widget.transaction != null) {

      titleController.text =
          widget.transaction!.title;

      valueController.text =
          widget.transaction!.value.toString();

      category =
          widget.transaction!.category;

      type =
          widget.transaction!.type;
    }
  }

  @override
  void dispose() {

    titleController.dispose();

    valueController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Padding(

      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom:
            MediaQuery.of(context)
                    .viewInsets
                    .bottom +
                20,
      ),

      child: SingleChildScrollView(

        child: Form(

          key: _formKey,

          child: Column(

            mainAxisSize:
                MainAxisSize.min,

            children: [

              Text(
                widget.transaction == null
                    ? 'Nova Transação'
                    : 'Editar Transação',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge,
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: titleController,
                style: const TextStyle(
                  color: Colors.white,
                ),
                decoration: const InputDecoration(
                  labelText: 'Título',
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (value) {

                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Informe o título';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: valueController,
                style: const TextStyle(
                  color: Colors.white,
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Valor',
                  prefixIcon: Icon(Icons.attach_money),
                ),
                validator: (value) {

                  if (value == null ||
                      value.trim().isEmpty) {
                    return 'Informe o valor';
                  }

                  final parsed =
                      double.tryParse(
                    value.replaceAll(',', '.'),
                  );

                  if (parsed == null) {
                    return 'Valor inválido';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: category,
                dropdownColor: Colors.black,
                style: const TextStyle(
                  color: Colors.white,
                ),
                iconEnabledColor: Colors.white,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  prefixIcon: Icon(Icons.category),
                ),
                items: const [

                  DropdownMenuItem(
                    value: 'Alimentação',
                    child: Text('Alimentação'),
                  ),

                  DropdownMenuItem(
                    value: 'Salário',
                    child: Text('Salário'),
                  ),

                  DropdownMenuItem(
                    value: 'Transporte',
                    child: Text('Transporte'),
                  ),

                  DropdownMenuItem(
                    value: 'Lazer',
                    child: Text('Lazer'),
                  ),

                  DropdownMenuItem(
                    value: 'Estudos',
                    child: Text('Estudos'),
                  ),

                  DropdownMenuItem(
                    value: 'Outros',
                    child: Text('Outros'),
                  ),
                ],
                onChanged: (value) {

                  if (value != null) {

                    setState(() {
                      category = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: type,
                dropdownColor: Colors.black,
                style: const TextStyle(
                  color: Colors.white,
                ),
                iconEnabledColor: Colors.white,
                decoration: const InputDecoration(
                  labelText: 'Tipo',
                  prefixIcon: Icon(Icons.swap_vert),
                ),
                items: const [

                  DropdownMenuItem(
                    value: 'Entrada',
                    child: Text(
                      'Entrada',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),

                  DropdownMenuItem(
                    value: 'Saída',
                    child: Text(
                      'Saída',
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
                onChanged: (value) {

                  if (value != null) {

                    setState(() {
                      type = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () async {

                  if (_formKey.currentState!
                      .validate()) {

                    final transaction =
                        TransactionModel(
                      id: widget.transaction?.id,
                      title:
                          titleController.text.trim(),
                      value: double.parse(
                        valueController.text
                            .replaceAll(',', '.'),
                      ),
                      type: type,
                      category: category,
                      date:
                          DateTime.now().toString(),
                    );

                    if (widget.transaction == null) {

                      await context
                          .read<TransactionProvider>()
                          .addTransaction(transaction);

                    } else {

                      await context
                          .read<TransactionProvider>()
                          .updateTransaction(
                            transaction,
                          );
                    }

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  }
                },
                child: Text(
                  widget.transaction == null
                      ? 'Salvar'
                      : 'Atualizar',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
