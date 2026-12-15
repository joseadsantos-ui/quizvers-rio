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
- Login opcional com Google para preencher o nome.

## Executar localmente

O projeto não usa dependências ou processo de build. Para testar:

```bash
python -m http.server 8080
```

Acesse `http://localhost:8080`.

> O login Google e a instalação como aplicativo exigem HTTPS. Em desenvolvimento, `localhost` é considerado uma origem segura.
> A leitura por câmera também exige HTTPS ou `localhost` e permissão de acesso à câmera.

## Configurar login com Google

1. Crie um cliente OAuth de tipo **Aplicativo da Web** no Google Cloud Console.
2. Adicione a URL do aplicativo em **Origens JavaScript autorizadas**.
3. Informe o Client ID em [config.js](./config.js):

```js
window.APP_CONFIG = {
  googleClientId: "SEU_CLIENT_ID.apps.googleusercontent.com"
};
```

Sem o Client ID, o aplicativo continua funcionando normalmente, mas o botão de login permanece indisponível.

## Instalar

Com o aplicativo aberto por HTTPS ou `localhost`, use a opção **Instalar aplicativo** do navegador. Também é possível usar o botão **Instalar** exibido pelo app.

## Estrutura

- `index.html`: interface e lógica do quiz.
- `manifest.webmanifest`: configuração da PWA.
- `sw.js`: cache e funcionamento offline.
- `config.js`: configuração do login Google.
- `icons/`: ícones usados na instalação.
- `vendor/`: bibliotecas locais para QR Code e leitura pela câmera.
