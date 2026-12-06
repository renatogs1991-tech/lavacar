# Sistema de gestão para estética automotiva

Painel do dono (`index.html`) + página pública de agendamento (`/agendar`).
Tudo no plano gratuito: **Supabase** (banco + login) e **Vercel** (hospedagem). Sem build, sem instalar nada.

## 1. Criar o banco (Supabase)
1. Crie uma conta em supabase.com e clique em **New project** (guarde a senha do banco).
2. Abra **SQL Editor > New query**, cole todo o conteúdo de `schema.sql` e clique em **Run**.
3. Vá em **Project Settings > API** e copie a **Project URL** e a chave **anon public**.
4. Abra o `config.js` e cole os dois valores. Ajuste também nome da loja, WhatsApp e horários.

## 2. Publicar (Vercel)
1. Crie uma conta em vercel.com.
2. Em **Add New > Project**, envie esta pasta (pelo GitHub, ou arrastando a pasta no painel) e clique em **Deploy**.
3. Seu painel fica em `https://seu-projeto.vercel.app` e o link dos clientes em `https://seu-projeto.vercel.app/agendar`.

## 3. Primeiro acesso
1. Abra o painel, digite e-mail e senha e toque em **Criar conta**. Confirme o e-mail se o Supabase pedir.
2. **Importante:** depois de criar a sua conta, no Supabase vá em **Authentication > Sign In / Providers** e desative **Allow new users to sign up**. Assim ninguém mais cria conta no seu painel.
3. Cadastre serviços reais (apague os de exemplo), clientes, e compartilhe o link `/agendar` no Instagram e WhatsApp.

## Como funciona
- O cliente escolhe serviço, dia e horário livre em `/agendar`. O pedido aparece na sua agenda com a etiqueta **Site**.
- Você conclui o serviço no painel e o valor entra no faturamento do mês.
- O botão **Lembrete** abre o WhatsApp do cliente com a mensagem pronta.
- Visitantes não veem dados de clientes nem de agenda: só os horários ocupados e os serviços ativos.

## Limites do plano gratuito
- Supabase gratuito pausa projetos sem uso por cerca de 1 semana (basta reativar no painel). Faça backup de vez em quando em **Database > Backups** ou exportando as tabelas em CSV.
- Esta versão atende **uma loja** (um dono). Várias lojas ou funcionários com permissões diferentes exigem mudanças no banco.
- Lembretes automáticos por WhatsApp, pagamento online e envio de e-mail não estão incluídos (costumam ser pagos).
- Se guardar dados de clientes reais, informe-os sobre o uso dos dados (LGPD).

## Ideias para evoluir
Duração por serviço (bloquear mais de 1 horário), dias de folga, fotos antes/depois, ordem de serviço com checklist, relatórios por período.
