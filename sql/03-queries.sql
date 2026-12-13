-- 1. نمایش مشتریان
SELECT * FROM public.customers
ORDER BY customer_id;

-- 2. نمایش محصولات
SELECT * FROM public.products
ORDER BY product_id;

-- 3. نمایش فاکتور شماره ۱۰۱
SELECT * FROM public.invoices
WHERE invoice_id = 101;

-- 4. نمایش اقلام فاکتور
SELECT * FROM public.invoice_items
WHERE invoice_id = 101
ORDER BY product_id;

-- 5. نمایش نام محصولات و مبلغ هر قلم
SELECT p.product_name, ii.quantity, ii.unit_price,
       ii.quantity * ii.unit_price AS subtotal
FROM public.invoice_items AS ii
JOIN public.products AS p ON ii.product_id = p.product_id
WHERE ii.invoice_id = 101
ORDER BY p.product_id;

-- 6. محاسبه مجموع اقلام فاکتور
SELECT SUM(quantity * unit_price) AS total_amount
FROM public.invoice_items
WHERE invoice_id = 101;

-- 7. نمایش مشتری شماره ۱ و محصولات خریداری‌شده
SELECT c.customer_id, c.first_name, c.last_name,
       i.invoice_id, p.product_name, ii.quantity,
       ii.unit_price, ii.quantity * ii.unit_price AS subtotal
FROM public.customers AS c
JOIN public.invoices AS i ON c.customer_id = i.customer_id
JOIN public.invoice_items AS ii ON i.invoice_id = ii.invoice_id
JOIN public.products AS p ON ii.product_id = p.product_id
WHERE c.customer_id = 1
ORDER BY i.invoice_id, p.product_id;
