# Corinthians App (Flutter)

App com login de **usuário** e **administrador**, menu com ícones para **História** e **Títulos**, e painel do administrador para **listar, incluir e excluir** usuários.

## Requisitos do projeto atendidos
- **Dart/Flutter** ✔
- **Banco de dados local** – SQLite com `sqflite` (`lib/database/db_helper.dart`) ✔
- **Compartilhamento** – `share_plus` nas telas de História e Títulos ✔

## Rodar pelo VS Code no Chrome (F5)
1. Abra a pasta do projeto no VS Code (`File > Open Folder`).
2. Aperte **F5** (ou *Run > Start Debugging*).
   A configuração **"Corinthians App (Chrome)"** já é a padrão: ela roda
   `preparar.bat` automaticamente (só na primeira vez demora) e abre o app
   numa janela do Chrome.
3. Para parar: **Shift+F5**. Para recarregar após editar o código: **Ctrl+F5**
   ou o botão de reload na barra de depuração.

Alternativa sem VS Code: dois cliques em `rodar_chrome.bat`.

## Passo a passo manual (se preferir)
1. Instale o Flutter SDK e as extensões **Flutter** e **Dart** no VS Code.
2. Descompacte esta pasta e abra-a no VS Code (`File > Open Folder`).
3. No terminal do VS Code, gere as pastas de plataforma (web e android):
   ```
   flutter create --platforms=web,android .
   ```
4. Baixe as dependências:
   ```
   flutter pub get
   ```
5. **Só para o Chrome**: gere os arquivos do SQLite para web (uma única vez):
   ```
   dart run sqflite_common_ffi_web:setup
   ```
   Isso cria `web/sqlite3.wasm` e `web/sqflite_sw.js`.
6. Rode:
   - **Chrome:** no VS Code escolha **"Corinthians App (Chrome)"** na aba
     *Run and Debug* e aperte **F5**, ou no terminal:
     `flutter run -d chrome --web-port 8080`
   - **Android:** abra o emulador e escolha **"Corinthians App (Android)"**.

> No Chrome o banco fica salvo no navegador (IndexedDB) e é ligado à porta.
> Por isso usamos sempre a porta **8080**: se mudar a porta, os usuários
> cadastrados "somem" (ficam em outro banco).
>
> O app não roda no Windows desktop (o `sqflite` não abre lá).

## Acesso de administrador (já vem cadastrado)
- E-mail: `admin@corinthians.com`
- Senha: `admin123`

Usuários comuns se cadastram em **"Não tem conta? Cadastre-se"** na tela de login,
ou são incluídos pelo administrador.

## Estrutura
```
lib/
├── main.dart                  # Tema preto e branco + rota inicial
├── models/usuario.dart        # Modelo Usuario
├── database/db_helper.dart    # SQLite: login, inserir, listar, excluir
├── data/conteudo.dart         # Textos da história e lista de títulos
├── widgets/logo_timao.dart    # Marca genérica (troque pelo escudo se quiser)
└── screens/
    ├── login_screen.dart      # Abas Usuário / Administrador
    ├── cadastro_screen.dart   # Cadastro (usuário ou admin)
    ├── home_screen.dart       # Menu com ícones História e Títulos
    ├── historia_screen.dart   # Linha do tempo + compartilhar
    ├── titulos_screen.dart    # Sala de troféus + compartilhar
    └── admin_screen.dart      # Lista, inclui e exclui usuários
```

## Fluxo
- **Login usuário** → Menu (ícones História / Títulos)
- **Login administrador** → Lista de usuários (botão **Incluir**, ícone de lixeira
  ou deslizar para a esquerda para **Excluir**). Os ícones de História e Títulos
  também ficam na barra superior.

## Fotos e escudo
- O escudo fica em `assets/escudo.png` (login e menu).
- As fotos dos títulos ficam em `assets/titulos/` e são ligadas aos títulos e à
  história em `lib/data/conteudo.dart` (lista `fotos:` de cada título e campo
  `foto:` de cada marco). Para trocar uma foto, substitua o arquivo mantendo o
  nome, ou edite o caminho/legenda nesse arquivo.
- Na tela de Títulos, deslize ou use as setas para ver as fotos; toque numa foto
  para ampliar.
- Depois de mudar imagens, **pare o app e rode de novo** (o hot reload não
  carrega arquivos novos de assets).

> Obs.: as senhas ficam em texto puro no banco local, o que é aceitável para um
> trabalho acadêmico, mas não para um app em produção.
