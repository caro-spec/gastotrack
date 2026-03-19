# GastoTrack

Aplicación de registro de gastos con autenticación multi-usuario, backend Supabase y hosting en Vercel.

## Setup Supabase

Ejecutá este SQL en **Supabase → SQL Editor**:

```sql
create table if not exists gastos (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,
  fecha timestamptz default now() not null,
  monto numeric not null,
  descripcion text not null,
  rubro text not null,
  negocio text default 'Sin especificar',
  forma_pago text,
  persona text default 'Yo',
  texto_original text,
  created_at timestamptz default now()
);

create table if not exists user_config (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id) on delete cascade not null unique,
  payments jsonb default '["Efectivo","Mercado Pago","Tarjeta de crédito","Tarjeta de débito","Transferencia"]',
  people jsonb default '["Yo"]',
  updated_at timestamptz default now()
);

alter table gastos enable row level security;
alter table user_config enable row level security;

create policy "Users see own gastos" on gastos
  for all using (auth.uid() = user_id);

create policy "Users see own config" on user_config
  for all using (auth.uid() = user_id);
```

## Deploy en Vercel

1. Subí esta carpeta a un repositorio GitHub
2. Entrá a vercel.com → New Project → importá el repo
3. Deploy (sin configuración extra necesaria)
