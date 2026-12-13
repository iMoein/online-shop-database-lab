-- Run once after 01-schema.sql on a NEW empty database.
BEGIN;
INSERT INTO public.customers (customer_id, first_name, last_name, email) VALUES
(1, 'معین', 'قزلباش', 'moein@example.com'),
(2, 'علی', 'احمدی', 'ali@example.com'),
(3, 'رضا', 'محمدی', 'reza@example.com');
INSERT INTO public.products
(product_id, product_name, price, product_type)
VALUES
(1, 'موس', 500000, 'لوازم جانبی'),
(2, 'کیبورد', 1200000, 'لوازم جانبی'),
(3, 'مانیتور', 8500000, 'نمایشگر'),
(4, 'فلش مموری', 350000, 'حافظه'),
(5, 'هارد اکسترنال', 4200000, 'حافظه');
INSERT INTO public.invoices
(invoice_id, customer_id, invoice_date, total_amount)
VALUES
(101, 1, CURRENT_DATE, 0);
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
