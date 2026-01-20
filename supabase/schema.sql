-- 1. Create Stores Table
CREATE TABLE stores (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  currency TEXT DEFAULT 'USD',
  tax_rate DECIMAL(5,2) DEFAULT 0.00,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- 2. Create Employees Table
CREATE TABLE employees (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  store_id UUID REFERENCES stores(id),
  name TEXT NOT NULL,
  specialty TEXT,
  is_active BOOLEAN DEFAULT true
);

-- 3. Create Services Table
CREATE TABLE services (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  price DECIMAL(10,2),
  duration_minutes INT NOT NULL,
  buffer_minutes INT DEFAULT 10
);

-- 4. Create Bookings Table
CREATE TABLE bookings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_name TEXT NOT NULL,
  customer_phone TEXT,
  service_id UUID REFERENCES services(id),
  employee_id UUID REFERENCES employees(id),
  start_time TIMESTAMPTZ NOT NULL,
  status TEXT DEFAULT 'pending'
);
