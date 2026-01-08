-- Main Table
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name TEXT,
    price NUMERIC
);

-- Audit Table
CREATE TABLE product_audit (
    audit_id SERIAL PRIMARY KEY,
    product_id INT,
    operation TEXT,
    old_data JSONB,
    new_data JSONB,
    changed_at TIMESTAMP DEFAULT NOW()
);

-- Audit Function
CREATE OR REPLACE FUNCTION audit_product_changes()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'UPDATE' THEN
        INSERT INTO product_audit (
            product_id,
            operation,
            old_data,
            new_data
        )
        VALUES (
            OLD.id,
            TG_OP,
            row_to_json(OLD),
            row_to_json(NEW)
        );
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger
CREATE TRIGGER product_audit_trigger
AFTER UPDATE ON products
FOR EACH ROW
EXECUTE FUNCTION audit_product_changes();

-- Test
INSERT INTO products (name, price) VALUES ('Mobile', 15000);
UPDATE products SET price = 18000 WHERE id = 1;

SELECT * FROM product_audit;
