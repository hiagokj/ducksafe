class Validators {
  static String? requiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Campo obrigatório';
    }

    return null;
  }

  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe o email';
    }

    if (!value.contains('@')) {
      return 'Email inválido';
    }

    return null;
  }

  static String? money(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe um valor';
    }

    final parsed = double.tryParse(value.replaceAll(',', '.'));

    if (parsed == null) {
      return 'Valor inválido';
    }

    return null;
  }
}
