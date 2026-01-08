CREATE OR REPLACE FUNCTION calculate_total(
    price NUMERIC,
    quantity INT
)
RETURNS NUMERIC AS $$
BEGIN
    RETURN price * quantity;
END;

-- Usage
SELECT calculate_total(200, 4);
