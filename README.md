# ImagoBank

Aplicação React/Vite para autenticar usuários internos com Supabase Auth, enviar imagens para Supabase Storage e registrar os metadados no banco Postgres do Supabase.

## Como rodar

1. Instale as dependências:
   `npm install`

2. Crie um arquivo `.env.local` com as variáveis do seu projeto Supabase:

   ```env
   VITE_SUPABASE_URL="SUA_URL_DO_SUPABASE"
   VITE_SUPABASE_ANON_KEY="SUA_ANON_KEY_PUBLICA_DO_SUPABASE"
   ```

3. No painel do Supabase, abra o SQL Editor e execute o arquivo `supabase-schema.sql`.

4. Rode o app:
   `npm run dev`

5. Acesse:
   `http://127.0.0.1:3000`

## Supabase

O arquivo `supabase-schema.sql` cria:

- tabela `public.images`;
- índice por usuário e data;
- políticas RLS para cada usuário acessar apenas as próprias imagens;
- bucket público `images`;
- políticas de upload e exclusão no Storage por pasta de usuário.

## Usuários

O app não permite cadastro público. Crie os usuários pelo painel do Supabase em:

Authentication > Users > Add user

Depois disso, cada usuário entra no ImagoBank usando o e-mail e a senha definidos pela administração.

## GitHub Pages

Para publicar no GitHub Pages, configure o repositório para usar GitHub Actions em:

Settings > Pages > Build and deployment > Source > GitHub Actions

Depois adicione estes secrets no repositório:

- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`

Ao enviar alterações para a branch `main`, o workflow `.github/workflows/deploy-pages.yml` gera o build e publica o app.
