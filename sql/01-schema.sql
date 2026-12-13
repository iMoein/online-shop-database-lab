-- Run only on a NEW empty online_shop database.
BEGIN;
CREATE TABLE public.customers
(
    customer_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    email character varying(255) NOT NULL,
    PRIMARY KEY (customer_id)
);

ALTER TABLE IF EXISTS public.customers
    OWNER to postgres;

COMMENT ON TABLE public.customers
    IS 'Customer information';

CREATE TABLE public.products
(
    product_id integer NOT NULL,
    product_name character varying(100) NOT NULL,
    price numeric(15, 0) NOT NULL,
    product_type character varying(50) NOT NULL,
    PRIMARY KEY (product_id)
);

ALTER TABLE IF EXISTS public.products
    OWNER to postgres;

COMMENT ON TABLE public.products
    IS 'Product information';

CREATE TABLE public.invoices
(
    invoice_id integer NOT NULL,
    customer_id integer NOT NULL,
    invoice_date date NOT NULL,
    total_amount numeric(15, 0) NOT NULL,
    PRIMARY KEY (invoice_id),
    CONSTRAINT fk_invoices_customer FOREIGN KEY (customer_id)
        REFERENCES public.customers (customer_id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);

ALTER TABLE IF EXISTS public.invoices
    OWNER to postgres;

COMMENT ON TABLE public.invoices
    IS 'Invoice information';

CREATE TABLE public.invoice_items
(
    invoice_id integer NOT NULL,
    product_id integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(15, 0) NOT NULL,
    PRIMARY KEY (invoice_id, product_id),
    CONSTRAINT fk_items_invoice FOREIGN KEY (invoice_id)
        REFERENCES public.invoices (invoice_id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_items_product FOREIGN KEY (product_id)
        REFERENCES public.products (product_id) MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);

ALTER TABLE IF EXISTS public.invoice_items
    OWNER to postgres;

COMMENT ON TABLE public.invoice_items
    IS 'Invoice item details';
ALTER TABLE public.products ADD CONSTRAINT chk_product_price CHECK (price >= 0);
ALTER TABLE public.invoices ADD CONSTRAINT chk_invoice_total CHECK (total_amount >= 0);
ALTER TABLE public.invoice_items ADD CONSTRAINT chk_item_quantity CHECK (quantity > 0);
ALTER TABLE public.invoice_items ADD CONSTRAINT chk_item_price CHECK (unit_price >= 0);
ALTER TABLE public.customers ADD CONSTRAINT uq_customer_email UNIQUE (email);
COMMIT;
