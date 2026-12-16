# 3ALOG Dashboard — PDCO (sem login)

## Configuração
1. Crie/acesse o projeto no Supabase.
2. Em **Project Settings → API Keys**, copie a **Project URL** e a **Publishable key** (ou anon key legada).
3. Preencha `config.js` com esses dois valores. Nunca utilize `service_role` ou secret key no navegador.
4. No **SQL Editor**, execute o arquivo `supabase-schema.sql` atualizado. Ele cria as novas colunas e preserva os registros antigos.
5. Abra `index.html` com Live Server para testar.
6. Publique os arquivos da pasta na raiz do repositório GitHub e habilite **Settings → Pages → Deploy from a branch → main → /(root)**.

## Funcionalidades
- Visão automática do dia anterior (realizado) e do dia atual (programado).
- Comparativo do dia atual: programado, realizado e diferença.
- Remoções, entradas/saídas de vazios, entradas/saídas de cheios e pré-stacking em indicadores independentes.
- Ocupação separada de cheios e vazios, com capacidade total.
- Histórico compartilhado, edição por data e impressão / salvar como PDF.

## Importante sobre segurança
O projeto está sem login. As políticas do SQL permitem que visitantes com acesso ao site leiam e alterem os registros. O nome do responsável é apenas informativo e não autentica ninguém. Salvar novamente uma data substitui os dados daquele dia. Use somente após aprovação da TI e não publique informações internas/confidenciais sem autorização.

## Registros antigos
As colunas anteriores permanecem no banco para preservar o histórico, mas o novo painel utiliza as colunas operacionais discriminadas acima. Registros antigos não serão convertidos automaticamente para os novos indicadores; será necessário lançar os valores corretos para as datas desejadas.
