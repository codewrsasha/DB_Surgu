-- Найти самокат, который чаще всего был в ремонте
SELECT
    s.serial_number,
    m.name AS model_name,
    COUNT(r.repair_id) AS repair_count
FROM scooters s
JOIN repairs r
    ON s.serial_number = r.fk_scooter_serial_number
JOIN models m
    ON s.fk_model_id = m.model_id
GROUP BY s.serial_number, model_name
ORDER BY repair_count DESC
LIMIT 1;

-- Сколько заработали за последний месяц
SELECT
    SUM(cost) AS total_income 
FROM payments 
WHERE payment_status = 'Оплата проведена' 
    AND paid_at >= '2026-11-01'
    AND paid_at < '2026-12-01';  

-- Сколько раз за год арендовали каждую модель самоката
SELECT
    m.name AS model_name,
    COUNT(r.rental_id) AS rental_count
FROM models m
LEFT JOIN scooters s
    ON m.model_id = s.fk_model_id
LEFT JOIN rentals r
    ON s.serial_number = r.fk_scooter_serial_number
    AND r.start_time >= '2026-01-01'
    AND r.start_time < CURRENT_DATE
GROUP BY m.model_id, model_name
ORDER BY rental_count DESC;

-- Сколько раз за год в среднем арендуют каждый самокат
SELECT
    ROUND(AVG(rental_count), 2) AS avg_rentals
FROM (
    SELECT
        s.serial_number,
        COUNT(r.rental_id) AS rental_count
    FROM scooters s
    LEFT JOIN rentals r
        ON s.serial_number = r.fk_scooter_serial_number
        AND r.start_time >= '2026-01-01'
        AND r.start_time < CURRENT_DATE
    GROUP BY s.serial_number
) AS avg_rents_per_scooter;

-- Найти месяц, в котором зарегистрировалось больше всего пользователей
SELECT
    TO_CHAR(registred_date, 'YYYY-MM') AS month,
    COUNT(user_id) AS registred_count
FROM users
GROUP BY month
ORDER BY registred_count DESC
LIMIT 1;

-- Найти количество использований каждого метода оплаты за год
SELECT
    payment_method,
    COUNT(payment_id) AS payment_count
FROM payments
WHERE paid_at >= '2026-01-01'
    AND paid_at < CURRENT_DATE
    AND payment_status = 'Оплата проведена'
GROUP BY payment_method;