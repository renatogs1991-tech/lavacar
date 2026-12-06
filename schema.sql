-- Cole este arquivo inteiro no Supabase: SQL Editor > New query > Run

create table services (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price numeric not null,
  price_from boolean not null default false,
  active boolean not null default true,
  created_at timestamptz default now()
);
create table clients (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text,
  car text,
  created_at timestamptz default now()
);
create table appointments (
  id uuid primary key default gen_random_uuid(),
  client_id uuid references clients(id) on delete set null,
  client_name text not null,
  client_phone text,
  car text,
  service_id uuid references services(id) on delete set null,
  service_name text,
  price numeric not null default 0,
  date date not null,
  time time not null,
  status text not null default 'agendado' check (status in ('agendado','concluido','cancelado')),
  source text not null default 'painel',
  created_at timestamptz default now()
);
create table expenses (
  id uuid primary key default gen_random_uuid(),
  description text not null,
  amount numeric not null,
  date date not null default current_date,
  created_at timestamptz default now()
);

-- Segurança: só quem está logado mexe nos dados
alter table services enable row level security;
alter table clients enable row level security;
alter table appointments enable row level security;
alter table expenses enable row level security;

create policy "dono services" on services for all to authenticated using (true) with check (true);
create policy "dono clients" on clients for all to authenticated using (true) with check (true);
create policy "dono appointments" on appointments for all to authenticated using (true) with check (true);
create policy "dono expenses" on expenses for all to authenticated using (true) with check (true);
-- Visitantes (clientes) só enxergam os serviços ativos
create policy "publico ve servicos" on services for select to anon using (active);

-- Horários ocupados de um dia (sem expor dados de ninguém)
create or replace function taken_slots(p_date date)
returns setof time language sql security definer set search_path = public as $$
  select time from appointments where date = p_date and status <> 'cancelado';
$$;

-- Agendamento feito pelo cliente no link público
create or replace function book_slot(p_name text, p_phone text, p_car text, p_service uuid, p_date date, p_time time)
returns uuid language plpgsql security definer set search_path = public as $$
declare s services%rowtype; new_id uuid;
begin
  if coalesce(trim(p_name),'') = '' or coalesce(trim(p_phone),'') = '' then raise exception 'dados_incompletos'; end if;
  if p_date < current_date then raise exception 'data_invalida'; end if;
  select * into s from services where id = p_service and active;
  if not found then raise exception 'servico_invalido'; end if;
  if exists (select 1 from appointments where date = p_date and time = p_time and status <> 'cancelado') then
    raise exception 'horario_ocupado';
  end if;
  insert into appointments (client_name, client_phone, car, service_id, service_name, price, date, time, source)
  values (left(trim(p_name),80), left(trim(p_phone),30), left(coalesce(p_car,''),80), s.id, s.name, s.price, p_date, p_time, 'site')
  returning id into new_id;
  return new_id;
end $$;

grant execute on function taken_slots(date) to anon, authenticated;
grant execute on function book_slot(text,text,text,uuid,date,time) to anon, authenticated;

-- Serviços do Renato Lava Car
insert into services (name, price, price_from) values
('Instalação de insulfilm', 0, false),
('Polimento automotivo', 350, true),
('Polimento de faróis + vitrificação', 130, false),
('Higienização e hidratação de bancos de couro', 120, false),
('Higienização interna', 350, false),
('Higienização somente bancos', 150, false),
('Lavagem automotiva', 70, true),
('Lavagem de motor', 80, true);
