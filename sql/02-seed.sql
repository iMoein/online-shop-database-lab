-- Run once after 01-schema.sql on a NEW empty database.
BEGIN;
INSERT INTO public.customers (first_name, last_name, email) VALUES
('معین', 'قزلباش', 'moein@example.com'),
('علی', 'احمدی', 'ali@example.com'),
('رضا', 'محمدی', 'reza@example.com');
INSERT INTO public.products
(product_name, price, product_type)
VALUES
('موس', 500000, 'لوازم جانبی'),
('کیبورد', 1200000, 'لوازم جانبی'),
('مانیتور', 8500000, 'نمایشگر'),
('فلش مموری', 350000, 'حافظه'),
('هارد اکسترنال', 4200000, 'حافظه');
INSERT INTO public.invoices
(customer_id, invoice_date, total_amount)
VALUES
(1, CURRENT_DATE, 0)
RETURNING invoice_id;
INSERT INTO public.invoice_items
(invoice_id, product_id, quantity, unit_price)
VALUES
(101, 1, 2, 500000),
(101, 2, 1, 1200000),
(101, 4, 3, 350000);
UPDATE public.invoices
SET total_amount = (
    SELECT SUM(quantity * unit_price)
    FROM public.invoice_items
    WHERE invoice_id = 101
)
WHERE invoice_id = 101;
COMMIT;
