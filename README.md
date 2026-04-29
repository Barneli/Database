# Database
Relational database system for a Building Materials Store. Includes complex SQL queries, schema normalization, and multi-database integration (Sales &amp; Inventory).
# Система баз даних «Магазин будівельних матеріалів» (Sales & Tovar)

Даний проєкт присвячений розробці та впровадженню реляційної системи баз даних для автоматизації бізнес-процесів магазину будівельних матеріалів. Робота виконана в межах курсу «Проектування автоматизованих інформаційних систем» (ПАІС).

## Мета проєкту
Створити структуру бази даних, яка дозволяє ефективно керувати асортиментом товарів, відстежувати продажі, вести облік клієнтів та контролювати роботу персоналу.

## Інструменти та технології
* **СУБД:** MySQL
* **Мова запитів:** SQL (DDL, DML)
* **Інструменти:** MySQL Workbench, phpMyAdmin
* **Методології:** Нормалізація БД (1NF, 2NF, 3NF), проектування ER-діаграм.

## Структура проекту
Проєкт розділений на дві основні логічні бази:

### 1. База даних `sales` (Операційна діяльність)
Містить інформацію про структуру магазину та щоденні транзакції:
* `staff` — дані про працівників магазину.
* `stores` — інформація про філії.
* `sales` — заголовок чеку (дата, номер, продавець).
* `items` — склад чеку (конкретні товари в кожному продажі).
* `part` — категорії товарів.
* `customer` — база постійних клієнтів.

### 2. База даних `tovar` (Склад та замовлення)
Фокусується на взаємодії з постачальниками та обліку запасів:
* `tovar` — повний перелік будівельних матеріалів.
* `prodavec` — дані про постачальників (продавців).
* `clients` — інформація про замовників.
* `zamovlennia` — облік оформлених замовлень.

## Приклади коду (SQL)

### Створення таблиці товарів
CREATE TABLE tovar (
    id_tovar INT AUTO_INCREMENT PRIMARY KEY,
    name_tovar VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES part(id)
);

### Вибірка даних (Аналіз продажів)
Запит, що об'єднує дані про клієнта та замовлені ним товари:
SELECT z.id_zamovlennia, c.prizv_client, t.name_tovar, t.price
FROM zamovlennia z
JOIN clients c ON z.id_client = c.id_client
JOIN tovar t ON z.id_tovar = t.id_tovar
ORDER BY z.id_zamovlennia;

## Візуалізація
![EER модель](EER_model.png)
