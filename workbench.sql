-- Count branches at a junction
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.canals (id TEXT PRIMARY KEY, parent TEXT);

INSERT INTO unishop.canals VALUES ('East', 'Fork'), ('West', 'Fork'), ('Fork', 'Lake'), ('Lake', NULL), ('North', 'Lake');

SELECT id, parent
FROM unishop.canals
ORDER BY id;

SELECT parent, COUNT(*) AS branches
FROM unishop.canals
WHERE parent IS NOT NULL
GROUP BY parent
ORDER BY parent;
