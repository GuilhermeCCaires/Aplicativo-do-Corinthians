# ⚫⚪ Corinthians App

Aplicativo em **Flutter/Dart** para torcedores do Sport Club Corinthians Paulista.
Tem login de **usuário** e de **administrador**, telas de **História** e **Títulos**
do clube, um **chat** entre os usuários e um painel para o administrador
**incluir e excluir** usuários.

---

## 📋 Requisitos do trabalho

| Requisito | Como foi atendido |
|---|---|
| Linguagem Dart/Flutter | Todo o app é feito em Flutter (`lib/`) |
| Banco de dados local | **SQLite** (`sqflite`), com as tabelas `usuarios` e `mensagens` — `lib/database/db_helper.dart` |
| Compartilhamento | **`share_plus`**: compartilhar marcos da história e títulos |

O app usa dois dos itens da lista (só um era obrigatório).

---

## ✨ Funcionalidades

### 🔐 Login
- Duas abas: **Usuário** e **Administrador**.
- Novos usuários se cadastram em **"Não tem conta? Cadastre-se"**.
- Validação de e-mail, de senha (mínimo de 4 caracteres) e de e-mail repetido.

### 🏠 Menu do usuário
- Ícone **HISTÓRIA**: linha do tempo de 1910 a 2026, com botão de compartilhar em cada marco.
- Ícone **TÍTULOS**: sala de troféus com o total de títulos. **Ao clicar no nome
  de uma competição**, aparecem as fotos (com setas e opção de ampliar), os anos
  das conquistas e o botão de compartilhar.
- Botão **CHAT DA FIEL**: abre o chat em grupo.

### 💬 Chat da Fiel
- Conversa em grupo entre os usuários do app.
- As suas mensagens ficam à direita e as dos outros à esquerda, com nome e hora.
- A tela busca mensagens novas sozinha a cada 2 segundos.
- Para apagar uma mensagem: **botão direito** sobre ela (no celular, segure o dedo).
  Cada usuário apaga as suas, e o administrador apaga qualquer uma.

### 🛡️ Painel do administrador
- Lista de todos os usuários cadastrados.
- Botão **Incluir**: cadastra um novo usuário.
- **Excluir**: pelo ícone de lixeira ou deslizando o item para a esquerda, com confirmação.
- Atalhos na barra de cima para História, Títulos e Chat.

---

## 🔑 Acesso de administrador

O administrador já vem cadastrado no banco:

| Campo | Valor |
|---|---|
| E-mail | `admin@corinthians.com` |
| Senha | `admin123` |

---

## 🛠️ O que precisa estar instalado

1. **Flutter SDK** (versão 3.19 ou mais recente) — <https://docs.flutter.dev/get-started/install/windows>
2. **VS Code** com as extensões **Flutter** e **Dart**
3. **Google Chrome**

Para conferir, rode no terminal:
```
flutter --version
flutter doctor
```
No `flutter doctor`, o importante é aparecer **Chrome** com ✓. Os avisos sobre
Android Studio e Visual Studio podem ser ignorados para rodar no Chrome.

---

## ▶️ Como rodar

> ⚠️ Coloque o projeto num caminho **simples**, sem acentos, espaços ou OneDrive.
> Exemplo: `C:\projetos\corinthians_app`.

### Opção 1: pelo VS Code (recomendado)
1. **File > Open Folder** e escolha a pasta onde está o `pubspec.yaml`.
2. Aperte **F5**.
3. Na primeira vez, o `preparar.bat` roda sozinho e prepara tudo, o que leva
   alguns minutos. Depois, o app abre numa janela do Chrome.

| Atalho | Ação |
|---|---|
| `F5` | Rodar |
| `Shift+F5` | Parar |
| `Ctrl+Shift+F5` | Reiniciar |

Se não abrir no Chrome, vá em *Run and Debug* (ícone de play com inseto) e
selecione **"Corinthians App (Chrome)"**.

### Opção 2: dois cliques
Dê dois cliques em **`rodar_chrome.bat`**.

### Opção 3: comandos manuais
```
flutter create --platforms=web,android .
flutter pub get
dart run sqflite_common_ffi_web:setup
flutter run -d chrome --web-port 8080
```

### Rodar no Android (opcional)
Abra um emulador do Android Studio ou conecte um celular, selecione
**"Corinthians App (Android)"** e aperte F5.

---

## 🧪 Testando o chat entre dois usuários

1. Rode o app (ele abre em `http://localhost:8080`).
2. Cadastre dois usuários.
3. Abra uma **segunda janela do Chrome** em `http://localhost:8080`.
4. Entre com um usuário em cada janela e troque mensagens. Elas aparecem na
   outra janela em cerca de 2 segundos.

---

## 📁 Estrutura do projeto

```
corinthians_app/
├── .vscode/
│   ├── launch.json          # Configurações do F5 (Chrome e Android)
│   └── tasks.json           # Roda o preparar.bat antes de abrir
├── assets/
│   ├── escudo.png           # Escudo exibido no login e no menu
│   └── titulos/             # Fotos das conquistas
├── lib/
│   ├── main.dart            # Início do app, tema preto e branco, SQLite no navegador
│   ├── models/
│   │   ├── usuario.dart     # Modelo de usuário
│   │   └── mensagem.dart    # Modelo de mensagem do chat
│   ├── database/
│   │   └── db_helper.dart   # SQLite: login, usuários e mensagens
│   ├── data/
│   │   └── conteudo.dart    # Textos da história, lista de títulos e fotos
│   ├── widgets/
│   │   └── logo_timao.dart  # Escudo (com marca genérica de reserva)
│   └── screens/
│       ├── login_screen.dart     # Login (usuário/admin)
│       ├── cadastro_screen.dart  # Cadastro de usuário
│       ├── home_screen.dart      # Menu: História, Títulos e Chat
│       ├── historia_screen.dart  # Linha do tempo
│       ├── titulos_screen.dart   # Sala de troféus com fotos
│       ├── chat_screen.dart      # Chat da Fiel
│       └── admin_screen.dart     # Lista, inclui e exclui usuários
├── test/widget_test.dart
├── preparar.bat             # Prepara o projeto (usado pelo F5)
├── rodar_chrome.bat         # Prepara e abre no Chrome
└── pubspec.yaml             # Dependências e assets
```

---

## 🗄️ Banco de dados

Arquivo `corinthians.db` (SQLite). No Chrome, ele fica salvo no próprio navegador
(IndexedDB).

**Tabela `usuarios`**

| Coluna | Tipo | Descrição |
|---|---|---|
| id | INTEGER | Chave primária |
| nome | TEXT | Nome do usuário |
| email | TEXT | Único, usado no login |
| senha | TEXT | Senha |
| is_admin | INTEGER | 1 = administrador, 0 = usuário |

**Tabela `mensagens`**

| Coluna | Tipo | Descrição |
|---|---|---|
| id | INTEGER | Chave primária |
| usuario_id | INTEGER | Autor da mensagem |
| nome | TEXT | Nome do autor |
| texto | TEXT | Conteúdo (até 500 caracteres) |
| data | INTEGER | Data e hora em milissegundos |

---

## 📦 Dependências

| Pacote | Uso |
|---|---|
| `sqflite` | Banco SQLite no Android/iOS |
| `sqflite_common_ffi_web` | Banco SQLite no Chrome |
| `path` | Caminho do arquivo do banco |
| `share_plus` | Compartilhamento |

---

## 🖼️ Trocar fotos e textos

- **Escudo:** substitua `assets/escudo.png`.
- **Fotos dos títulos:** coloque a imagem em `assets/titulos/` e ligue ao título em
  `lib/data/conteudo.dart`, na lista `fotos:`. Exemplo:
  ```dart
  FotoTitulo('$_t/minha_foto.jpg', 'Legenda da foto'),
  ```
- **Textos da história e anos dos títulos:** também em `lib/data/conteudo.dart`.
- Depois de mudar imagens, **pare e rode de novo** o app. O hot reload não
  carrega imagens novas.

---

## ❗ Problemas comuns

| Erro | Solução |
|---|---|
| `O termo "flutter" não é reconhecido` | O Flutter não está instalado ou não está no PATH. Adicione a pasta `flutter\bin` em *"Editar as variáveis de ambiente para sua conta"* → **Path** e **feche e abra o VS Code**. |
| `Building with plugins requires symlink support` | Rode `flutter config --no-enable-windows-desktop`, apague as pastas `windows` e `linux` e rode de novo. O `preparar.bat` já faz isso. |
| Os usuários cadastrados "sumiram" | O banco do Chrome depende da porta. Rode sempre na porta **8080** (o F5 e o `.bat` já usam essa porta). |
| Erro estranho ao rodar depois de copiar o projeto | Rode `flutter clean` e depois `flutter pub get`. |
| Imagem nova não aparece | Pare o app (`Shift+F5`) e rode de novo (`F5`). |

---

## ⚠️ Limitações

- **Chat local:** como o banco é local, só conversam usuários no **mesmo
  navegador ou aparelho**. Para conversar entre computadores diferentes seria
  preciso um servidor, como o Firebase.
- **Senhas em texto puro:** aceitável para um trabalho acadêmico, mas não para
  um app em produção.
- **Windows desktop:** o app não roda como programa do Windows, apenas no
  Chrome ou no Android.

---

## 👥 Autores

- _Nome do integrante 1_
- _Nome do integrante 2_

Projeto desenvolvido para a disciplina de _[nome da disciplina]_.

**Vai Corinthians! 🖤🤍**
