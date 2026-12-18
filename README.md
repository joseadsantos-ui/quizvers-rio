# Quiz de Aniversário

Aplicativo web instalável para criar um quiz personalizado sobre o aniversariante e compartilhar com amigos.

## Funcionalidades

- 48 perguntas prontas sobre gostos, hábitos e aniversário.
- Alternativas personalizadas em cada pergunta.
- Código compartilhável para enviar o quiz.
- QR Code para compartilhar e câmera para escanear o quiz.
- Resultado percentual, ranking local e revisão dos erros.
- Tema claro e escuro conforme o dispositivo.
- Instalação como PWA e funcionamento offline.
- Login opcional com Google ou e-mail/senha usando Supabase Auth.
- Backup automático dos quizzes na conta Supabase e ranking compartilhado.
- Terceiro botão para abrir os quizzes criados e ver o ranking completo de cada um.

## Executar localmente

O projeto não usa dependências ou processo de build. Para testar:

```bash
python -m http.server 8080
```

Acesse `http://localhost:8080`.

> A autenticação, instalação como aplicativo e login Google exigem HTTPS. Em desenvolvimento, `localhost` é considerado uma origem segura.
> A leitura por câmera também exige HTTPS ou `localhost` e permissão de acesso à câmera.

## Configurar login

1. Crie um projeto no [Supabase](https://supabase.com/).
2. Em **Authentication → Providers**, habilite **Email**. Configure confirmação de e-mail se desejar.
3. Para oferecer Google, habilite o provedor **Google** no Supabase e configure as credenciais OAuth do Google no painel. Cadastre a URL de callback apresentada pelo Supabase no Google Cloud Console.
4. Em **Authentication → URL Configuration**, defina a URL do app como **Site URL** e adicione-a às **Redirect URLs** autorizadas.
5. Copie a **Project URL** e a chave pública **Publishable key** (ou a chave pública legada `anon`) para [config.js](./config.js):

```js
window.APP_CONFIG = {
  supabaseUrl: "https://seu-projeto.supabase.co",
  supabasePublishableKey: "sb_publishable_sua_chave_publica"
};
```

Nunca coloque a chave `service_role` ou outra chave secreta no app. O login permite criar conta, entrar, sair e solicitar redefinição de senha. O Supabase pode exigir confirmação do e-mail antes do primeiro login.

## Backup automático e ranking compartilhado

1. Configure o Supabase e faça login no aplicativo.
2. No **SQL Editor** do Supabase, execute o conteúdo de [supabase-schema.sql](./supabase-schema.sql).
3. Crie um quiz: o código será salvo automaticamente na conta autenticada e poderá ser reaberto no terceiro botão, **Meus quizzes e rankings**.
4. As pontuações entram no ranking compartilhado por quiz. Para enviar pontuações, o jogador precisa estar autenticado; sem login, o ranking local continua disponível.

Os backups são privados por usuário usando RLS. O ranking público mostra somente nome de exibição e pontuação; os dados de conta não são expostos. Como a pontuação é enviada pelo cliente, o ranking é recreativo e não deve ser usado para prêmios ou competição que exija verificação antifraude.

## Instalar

Com o aplicativo aberto por HTTPS ou `localhost`, use a opção **Instalar aplicativo** do navegador. Também é possível usar o botão **Instalar** exibido pelo app.

## Estrutura

- `index.html`: interface e lógica do quiz.
- `manifest.webmanifest`: configuração da PWA.
- `sw.js`: cache e funcionamento offline.
- `config.js`: URL do projeto e chave pública do Supabase Auth.
- `supabase-schema.sql`: tabelas, índices e políticas RLS para backups e ranking.
- `icons/`: ícones usados na instalação.
- `vendor/`: bibliotecas locais para QR Code e leitura pela câmera.
