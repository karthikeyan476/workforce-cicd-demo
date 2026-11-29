WITH ranked_updates AS (
    SELECT
        employee_id,
        store,
        ROW_NUMBER() OVER (
            PARTITION BY employee_id
            ORDER BY updated_at DESC
        ) AS row_num
    FROM employee_updates
)
SELECT employee_id, store
FROM ranked_updates
WHERE row_num = 1
ORDER BY employee_id, store
