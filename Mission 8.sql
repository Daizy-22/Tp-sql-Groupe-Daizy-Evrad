START TRANSACTION;
INSERT INTO payments (user_id, amount)
VALUES (1, 249.00);
UPDATE users
SET name = CONCAT(name, ' (payant)')
WHERE id = 1;
COMMIT;
START TRANSACTION;

INSERT INTO payments (user_id, amount)
VALUES (1, 99.00);
SAVEPOINT sp1;
INSERT INTO users (name, email)
VALUES ('Erreur', 'LAN@gmail.com');
ROLLBACK TO sp1;
COMMIT;
