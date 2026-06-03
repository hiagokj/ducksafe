# 📋 Instruções: Hospedar no GitHub & GitHub Codespaces

## Passo 1: Inicializar Git Localmente

Abra o terminal no diretório do projeto (`ducksafe`) e execute:

```bash
# Inicializar repositório local
git init

# Adicionar todos os arquivos
git add .

# Primeiro commit
git commit -m "Initial commit: Duck Safe - Financial Management App"
```

## Passo 2: Criar Repositório no GitHub

1. Acesse [github.com](https://github.com) e faça login
2. Clique no **+** (canto superior direito) → **New repository**
3. Preencha:
   - **Repository name**: `ducksafe`
   - **Description**: `Financial Management App - Flutter`
   - **Visibility**: `Public` (para Codespaces funcionar bem)
   - NÃO inicialize com README/gitignore (já temos)
4. Clique **Create repository**

## Passo 3: Conectar Repositório Local ao GitHub

Na janela após criar o repo, copie os comandos e execute no seu terminal:

```bash
# Adicionar remote (copie a URL do seu repositório)
git remote add origin https://github.com/SEU-USUARIO/ducksafe.git

# Renomear branch para 'main' (se necessário)
git branch -M main

# Fazer push
git push -u origin main
```

## Passo 4: Abrir no GitHub Codespaces

### Opção A: Direto do GitHub
1. Acesse seu repositório em `github.com/SEU-USUARIO/ducksafe`
2. Clique em **Code** (botão verde)
3. Selecione aba **Codespaces**
4. Clique **Create codespace on main**

### Opção B: Via GitHub CLI
```bash
# Se tiver GitHub CLI instalado
gh codespace create -r SEU-USUARIO/ducksafe
```

## Passo 5: Aguardar Inicialização

O Codespaces vai:
1. Criar um container Ubuntu 22.04
2. Instalar Flutter SDK (via `post-create.sh`)
3. Executar `flutter pub get`
4. Abrir VS Code no navegador

⏳ **Isso pode levar 3-5 minutos na primeira execução**

## Passo 6: Rodar o App no Codespaces

Uma vez que o Codespaces está pronto:

```bash
# Terminal no VS Code (integrado)
flutter run -d chrome
```

O app será automaticamente aberto em `http://localhost:8080`

## ✅ Verificação

Dentro do Codespaces:

```bash
# Verificar Flutter
flutter --version

# Verificar pub dependencies
flutter pub get

# Rodar análise estática
flutter analyze

# Executar app
flutter run -d chrome
```

## 🔄 Atualizações Futuras

Para fazer push de novas mudanças:

```bash
git add .
git commit -m "Descrição da mudança"
git push origin main
```

O Codespaces sempre terá a versão mais recente do seu repositório.

## 📌 Notas Importantes

- **Codespaces é gratuito** para repositórios públicos (até 120 horas/mês)
- **Dados persistem** entre aberturas do Codespaces
- **Porta 8080** é forwarded automaticamente (Flutter Web)
- **DevTools** está disponível em `http://localhost:8100` (opcional)

## 🆘 Problemas Comuns

### Flutter não está instalado
```bash
# Aguarde o script post-create.sh executar (2-3 min)
# Ou execute manualmente:
bash .devcontainer/post-create.sh
```

### Erro ao fazer push
```bash
# Configure suas credenciais Git
git config --global user.name "Seu Nome"
git config --global user.email "seu.email@github.com"

# Tente fazer push novamente
git push origin main
```

### Porta 8080 não está acessível
```bash
# Verifique o forwarding de portas
# Em VS Code → Remote Explorer → Forwarded Ports
# Deve mostrar 8080 → localhost:8080
```

---

**Sucesso!** 🚀 Seu app está pronto para rodar no GitHub Codespaces!
