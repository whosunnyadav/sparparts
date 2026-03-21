-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- Categories table
create table if not exists categories (
  id uuid primary key default uuid_generate_v4(),
  name text not null,
  slug text unique not null,
  image_url text,
  created_at timestamptz default now()
);

-- Products table  
create table if not exists products (
  id uuid primary key default uuid_generate_v4(),
  name text not null,
  slug text not null,
  description text,
  price numeric not null,
  mrp numeric,
  stock_quantity integer default 0,
  category_id uuid references categories(id),
  brand text,
  compatible_models text[],
  sku text unique,
  images text[],
  rating numeric default 0,
  review_count integer default 0,
  is_featured boolean default false,
  is_active boolean default true,
  created_at timestamptz default now()
);

-- Orders table (no auth required, just email)
create table if not exists orders (
  id uuid primary key default uuid_generate_v4(),
  order_number text unique not null,
  customer_name text not null,
  customer_email text not null,
  customer_phone text not null,
  shipping_address jsonb not null,
  status text default 'pending',
  payment_method text default 'cod',
  payment_status text default 'pending',
  subtotal numeric not null,
  shipping_fee numeric default 0,
  total numeric not null,
  notes text,
  created_at timestamptz default now()
);

-- Order items table
create table if not exists order_items (
  id uuid primary key default uuid_generate_v4(),
  order_id uuid references orders(id) on delete cascade,
  product_id uuid references products(id),
  product_name text not null,
  product_image text,
  quantity integer not null,
  unit_price numeric not null,
  subtotal numeric not null
);

-- Create indexes for better query performance
create index if not exists idx_products_category on products(category_id);
create index if not exists idx_products_is_active on products(is_active);
create index if not exists idx_products_is_featured on products(is_featured);
create index if not exists idx_products_slug on products(slug);
create index if not exists idx_orders_customer_email on orders(customer_email);
create index if not exists idx_orders_status on orders(status);
create index if not exists idx_order_items_order_id on order_items(order_id);
create index if not exists idx_order_items_product_id on order_items(product_id);

-- Disable RLS for simplicity (enable later for production)
alter table categories disable row level security;
alter table products disable row level security;
alter table orders disable row level security;
alter table order_items disable row level security;
