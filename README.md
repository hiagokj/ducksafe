# Duck Safe 🦆

**Aplicativo de Controle Financeiro Pessoal** - Flutter + Provider + Hive/SQLite

Um aplicativo multiplataforma para gerenciar receitas e despesas com persistência de dados, autenticação de usuário e cálculo automático de saldo.

## 🎯 Funcionalidades

✅ **Gestão de Transações (CRUD)**
- Adicionar, editar e remover transações
- Classificação por categoria (Alimentação, Salário, Transporte, Lazer, Estudos, Outros)
- Tipo de transação (Entrada/Saída)

✅ **Dashboard Inteligente**
- Saldo total atualizado em tempo real
- Resumo de receitas e despesas
- Gráfico financeiro interativo
- Listagem de movimentações recentes

✅ **Autenticação & Persistência**
- Login e cadastro com validação
- Banco de dados **SQLite** (Mobile/Desktop)
- Banco de dados **Hive** com IndexedDB (Web)
- Auto-login ao abrir app

✅ **Tema & UX**
- Modo claro/escuro
- Material Design
- Interface responsiva

## 🏗️ Arquitetura

```
lib/
├── main.dart                 # Entry point
├── models/                   # Data models
│   ├── transaction_model.dart
│   └── user_model.dart
├── providers/                # State management (Provider)
│   ├── auth_provider.dart
│   ├── transaction_provider.dart
│   └── theme_provider.dart
├── repositories/             # Data layer
│   ├── auth_repository.dart
│   └── transaction_repository.dart
├── views/                    # UI Layer (MVVM)
│   ├── home/
│   ├── auth/
│   └── dashboard/
├── core/
│   ├── database/             # SQLite + Hive
│   ├── theme/
│   ├── services/
│   └── utils/
```

## 🚀 Como Rodar

### Local

```bash
# Clonar repositório
git clone https://github.com/seu-usuario/ducksafe.git
cd ducksafe

# Instalar dependências
flutter pub get

# Executar em diferentes plataformas
flutter run -d chrome          # Web
flutter run -d emulator-5554   # Android
flutter run -d ios             # iOS (macOS)
flutter run -d linux           # Linux
flutter run -d windows         # Windows
```

### GitHub Codespaces

1. Abra este repositório no [GitHub Codespaces](https://github.com/codespaces)
2. Aguarde a inicialização do container (Flutter será instalado automaticamente)
3. No terminal:
   ```bash
   flutter run -d chrome
   ```
4. Acesse em `http://localhost:8080`

## 📦 Dependências Principais

- **provider**: ^6.1.2 - State management
- **sqflite**: ^2.4.2 - SQLite (Mobile/Desktop)
- **hive**: ^2.2.3 - HiveDB (Web + Mobile)
- **hive_flutter**: ^1.1.0 - Integração Hive com Flutter
- **shared_preferences**: ^2.1.15 - Armazenamento simples
- **fl_chart**: ^0.68.0 - Gráficos
- **google_fonts**: ^6.2.1 - Fontes customizadas
- **intl**: ^0.20.2 - Internacionalização

## 🗄️ Banco de Dados

### SQLite (Mobile/Desktop)
```dart
// Criado automaticamente em: 
// - Android: /data/data/com.example.ducksafe/databases/ducksafe.db
// - iOS: <app-sandbox>/Documents/ducksafe.db
// - Windows/Linux: %APPDATA%/ducksafe/ducksafe.db
```

### Hive (Web)
```dart
// Persistência em IndexedDB do navegador
// Dados armazenados localmente no browser
```

## 📋 Requisitos Atendidos

- ✅ Gestão de Transações (CRUD)
- ✅ Cálculo Automático de Saldo
- ✅ Validação de Formulários
- ✅ Persistência Local (SQLite + Hive)
- ✅ Gerenciamento de Estado (Provider)
- ✅ Fluxo de Autenticação Real
- ✅ Operações CRUD via UI (BottomSheet)
- ✅ Navegação entre 3 telas
- ✅ Padrão MVVM
- ✅ Material Design

## 🔧 Desenvolvimento

### Hot Reload
```bash
flutter run
# No console, pressione 'r' para hot reload
```

### Análise Estática
```bash
flutter analyze
```

### Testes
```bash
flutter test
```

## 📱 Plataformas Suportadas

| Plataforma | Status | Storage |
|-----------|--------|---------|
| Web       | ✅ Funcional | Hive (IndexedDB) |
| Android   | ✅ Funcional | SQLite |
| iOS       | ✅ Funcional | SQLite |
| Windows   | ✅ Funcional | SQLite |
| Linux     | ✅ Funcional | SQLite |
| macOS     | ✅ Funcional | SQLite |

## 📚 Estrutura de Dados

### Users
```sql
CREATE TABLE users(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL
)
```

### Transactions
```sql
CREATE TABLE transactions(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  value REAL NOT NULL,
  type TEXT NOT NULL,        -- 'Entrada' ou 'Saída'
  category TEXT NOT NULL,    -- Categoria da transação
  date TEXT NOT NULL         -- Data em ISO 8601
)
```

## 🎓 Caso de Uso

**Cenário**: João quer controlar suas finanças pessoais

1. **Cadastro**: Cria conta com email e senha
2. **Login**: Autentica-se
3. **Dashboard**: Vê saldo atual (R$ 0,00 - sem transações)
4. **Adicionar**: Clica em + → Adiciona "Salário" (Entrada, R$ 2000)
5. **Dashboard Atualiza**: Saldo = R$ 2000
6. **Mais Transações**: Adiciona "Alimentação" (Saída, R$ 150)
7. **Saldo Final**: R$ 1850
8. **Editar**: Corrige valor de entrada → R$ 2500
9. **Logout**: Desconecta
10. **Auto-Login**: Abre app → volta ao dashboard automaticamente

## 🐛 Troubleshooting

### Flutter não reconhece plataforma web
```bash
flutter channel stable
flutter upgrade
flutter config --enable-web
```

### Erro de dependências
```bash
flutter clean
flutter pub get
```

### Hive não inicializa no web
- Verifique console do navegador (DevTools)
- Limpe cache do browser (Ctrl+Shift+Del)
- Tente em janela incógnita

## 📝 Licença

MIT - Livre para usar em projetos pessoais e educacionais.

## 👤 Autor

Desenvolvido para disciplina de Flutter/Dart.

---

**Status**: ✅ Pronto para produção (com aprimoramentos opcionais)

