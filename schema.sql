-- Tabla de gastos (vinculada a auth.users de Supabase)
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

-- Tabla de configuración por usuario
create table if not exists user_config (
  id uuid default gen_random_uuid() primary key,
  user_id uuid references auth.users(id) on delete cascade not null unique,
  payments jsonb default '["Efectivo","Mercado Pago","Tarjeta de crédito","Tarjeta de débito","Transferencia"]',
  people jsonb default '["Yo"]',
  updated_at timestamptz default now()
);

-- Row Level Security: cada usuario solo ve sus datos
alter table gastos enable row level security;
alter table user_config enable row level security;

create policy "Users see own gastos" on gastos
  for all using (auth.uid() = user_id);

create policy "Users see own config" on user_config
  for all using (auth.uid() = user_id);
