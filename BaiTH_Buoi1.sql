CREATE TABLE s_region (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(50)
);
CREATE TABLE s_dept (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    region_id NUMBER,
    CONSTRAINT fk_dept_region FOREIGN KEY (region_id)
    REFERENCES s_region(id)
);
CREATE TABLE s_title (
    title VARCHAR2(50) PRIMARY KEY
);
CREATE TABLE s_emp (
    id NUMBER PRIMARY KEY,
    last_name VARCHAR2(50),
    first_name VARCHAR2(50),
    userid VARCHAR2(20),
    start_date DATE,
    comments VARCHAR2(200),
    manager_id NUMBER,
    title VARCHAR2(50),
    dept_id NUMBER,
    salary NUMBER(10,2),
    commission_pct NUMBER(5,2),

    CONSTRAINT fk_emp_dept FOREIGN KEY (dept_id)
    REFERENCES s_dept(id),

    CONSTRAINT fk_emp_manager FOREIGN KEY (manager_id)
    REFERENCES s_emp(id)
);
CREATE TABLE s_customer (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    phone VARCHAR2(20),
    address VARCHAR2(100),
    city VARCHAR2(50),
    state VARCHAR2(50),
    country VARCHAR2(50),
    zip_code VARCHAR2(10),
    credit_rating VARCHAR2(10),
    sales_rep_id NUMBER,
    region_id NUMBER,
    comments VARCHAR2(200)
);
CREATE TABLE s_image (
    id NUMBER PRIMARY KEY,
    format VARCHAR2(20),
    use_filename VARCHAR2(5),
    filename VARCHAR2(100),
    image BLOB
);
CREATE TABLE s_longtext (
    id NUMBER PRIMARY KEY,
    use_filename VARCHAR2(5),
    filename VARCHAR2(100),
    text CLOB
);
CREATE TABLE s_product (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    short_desc VARCHAR2(200),
    longtext_id NUMBER,
    image_id NUMBER,
    suggested_whlsl_price NUMBER(10,2),
    whlsl_units NUMBER
);
CREATE TABLE s_ord (
    id NUMBER PRIMARY KEY,
    customer_id NUMBER,
    date_ordered DATE,
    date_shipped DATE,
    sales_rep_id NUMBER,
    total NUMBER(12,2),
    payment_type VARCHAR2(20),
    order_filled VARCHAR2(5)
);
CREATE TABLE s_item (
    ord_id NUMBER,
    item_id NUMBER,
    product_id NUMBER,
    price NUMBER(10,2),
    quantity NUMBER,
    quantity_shipped NUMBER,

    CONSTRAINT pk_item PRIMARY KEY (ord_id, item_id),

    CONSTRAINT fk_item_ord FOREIGN KEY (ord_id)
    REFERENCES s_ord(id),

    CONSTRAINT fk_item_product FOREIGN KEY (product_id)
    REFERENCES s_product(id)
);
CREATE TABLE s_inventory (
    product_id NUMBER,
    warehouse_id NUMBER,
    amount_in_stock NUMBER,
    reorder_point NUMBER,
    max_in_stock NUMBER,
    out_of_stock_explanation VARCHAR2(200),
    restock_date DATE,

    CONSTRAINT pk_inventory PRIMARY KEY (product_id, warehouse_id)
);
CREATE TABLE s_warehouse (
    id NUMBER PRIMARY KEY,
    region_id NUMBER,
    address VARCHAR2(100),
    city VARCHAR2(50),
    state VARCHAR2(50),
    country VARCHAR2(50),
    zip_code VARCHAR2(10),
    phone VARCHAR2(20),
    manager_id NUMBER
);
DESC s_emp;
SELECT table_name FROM user_tables;

INSERT INTO s_region VALUES (1, 'Asia');
INSERT INTO s_region VALUES (2, 'Europe');
--
INSERT INTO s_dept VALUES (10, 'Sales', 1);
INSERT INTO s_dept VALUES (50, 'IT', 1);
INSERT INTO s_dept VALUES (31, 'HR', 2);
INSERT INTO s_dept VALUES (42, 'Finance', 2);
--
INSERT INTO s_emp VALUES 
(1, 'Nguyen', 'Thi Truc Ha', 'trucha01',
 TO_DATE('15/05/1990','DD/MM/YYYY'),
 NULL, NULL, 'Manager', 10, 2000, NULL);
INSERT INTO s_emp VALUES 
(2, 'Nguyen', 'Ngoc Tuong Vy', 'vy02',
 TO_DATE('20/06/1991','DD/MM/YYYY'),
 NULL, 1, 'Staff', 10, 1500, NULL);
INSERT INTO s_emp VALUES 
(3, 'Tran', 'Thi Ni Na', 'nina03',
 TO_DATE('10/03/1991','DD/MM/YYYY'),
 NULL, 1, 'Staff', 50, 1200, NULL);
INSERT INTO s_emp VALUES 
(4, 'Nguyen', 'Cam Ly', 'camly04',
 TO_DATE('01/01/1992','DD/MM/YYYY'),
 NULL, 1, 'Staff', 31, 1800, NULL);
 INSERT INTO s_emp VALUES 
(6, 'Son', 'Minh Sam', 'son06',
 TO_DATE('10/10/1992','DD/MM/YYYY'),
 NULL, 1, 'Staff', 10, 1600, NULL);
INSERT INTO s_emp VALUES 
(7, 'Le', 'Sy Son', 'syson07',
 TO_DATE('12/12/1993','DD/MM/YYYY'),
 NULL, 1, 'Staff', 50, 1700, NULL);
 INSERT INTO s_emp VALUES 
(30, 'Nguyen', 'Lan', 'lan30',
 TO_DATE('10/10/1992','DD/MM/YYYY'),
 NULL, 1, 'Staff', 10, 1600, NULL);
INSERT INTO s_emp VALUES (10, 'Le', 'Nhan ', 'n1', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (11, 'My', 'Nhan ', 'n2', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (12, 'An', 'Nhan ', 'n3', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (13, 'Nhu', 'Nhan', 'n4', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (14, 'Ngoc', 'Nhan ', 'n5', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (15, 'Nhi', 'Nhan ', 'n6', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (16, 'Tam', 'Nhan ', 'n7', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (17, 'Hong', 'Nhan ', 'n8', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (18, 'Hieu', 'Nhan ', 'n9', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (19, 'Vui', 'Nhan ', 'n10', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (20, 'Tuan', 'Nhan ', 'n11', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (21, 'Mo', 'Nhan ', 'n12', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (22, 'Nga', 'Nhan ', 'n13', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (23, 'Khuong', 'Nhan ', 'n14', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (24, 'Minh', 'Nhan ', 'n15', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (25, 'Ma', 'Nhan ', 'n16', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (26, 'NaY', 'Nhan ', 'n17', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (27, 'Hau', 'Nhan ', 'n18', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (28, 'Nguyen', 'Nhan ', 'n19', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
INSERT INTO s_emp VALUES (29, 'Tai', 'Nhan ', 'n20', SYSDATE, NULL, 1, 'Staff', 10, 1200, NULL);
select * from s_emp;
--
INSERT INTO s_customer VALUES 
(101, 'Tú Châu', '0901111111', 'Ha Noi', 'Ha Noi', 'HN', 'VN', '10000', 'A', 2, 2, NULL);
INSERT INTO s_customer VALUES 
(102, 'Quoc Viet', '0902222222', 'TP HCM', 'HCM', 'HCM', 'VN', '70000', 'B', 3, 2, NULL);
INSERT INTO s_customer VALUES 
(103, 'Nhat Minh', '0903333333', 'Da Nang', 'Da Nang', 'DN', 'VN', '50000', 'A', 2, 2, NULL);
--
INSERT INTO s_product VALUES 
(1, 'Áo sơ mi', 'Áo sơ mi nam cao cấp', NULL, NULL, 300, 20);
INSERT INTO s_product VALUES 
(2, 'Túi xách', 'Túi xách thời trang nữ', NULL, NULL, 500, 15);
INSERT INTO s_product VALUES 
(3, 'Giày thể thao', 'Giày chạy bộ chất lượng cao', NULL, NULL, 700, 10);
INSERT INTO s_product VALUES (4, 'Pro Iphone17', 'đẹp và sang', NULL, NULL, 500, 10);
INSERT INTO s_product VALUES 
(101, 'Xe đạp mini', 'Xe đạp bicycle nhỏ gọn đi học', NULL, NULL, 1800, 8);
INSERT INTO s_product VALUES 
(5, 'Xe đạp địa hình', 'Xe đạp bicycle leo núi', NULL, NULL, 3200, 5);
INSERT INTO s_product VALUES 
(20, 'Ván trượt ski', 'Dụng cụ ski dùng cho thể thao mùa đông', NULL, NULL, 3500, 5);
--
INSERT INTO s_ord VALUES 
(1, 101, SYSDATE, SYSDATE, 2, 120000, 'Cash', 'Y');
INSERT INTO s_ord VALUES 
(2, 102, SYSDATE, SYSDATE, 3, 80000, 'Card', 'Y');
INSERT INTO s_ord VALUES 
(3, 101, SYSDATE, SYSDATE, 2, 150000, 'Cash', 'Y');
--
INSERT INTO s_item VALUES (1, 1, 1, 500, 2, 2);
INSERT INTO s_item VALUES (1, 2, 2, 100, 5, 5);
INSERT INTO s_item VALUES (2, 1, 3, 300, 1, 1);
INSERT INTO s_item VALUES (3, 1, 1, 500, 3, 3);
COMMIT;
--bài2
SELECT name AS "Ten khach hang",
       id   AS "Ma khach hang"
FROM s_customer
ORDER BY id DESC;
--cau2
SELECT first_name || ' ' || last_name AS "Employees",
       dept_id
FROM s_emp
WHERE dept_id IN (10, 50)
ORDER BY first_name;
--cau3
SELECT last_name, first_name
FROM s_emp
WHERE first_name LIKE '%S%'
   OR last_name LIKE '%S%';
--cau4
SELECT userid, start_date
FROM s_emp
WHERE start_date BETWEEN 
      TO_DATE('14/05/1990','DD/MM/YYYY')
  AND TO_DATE('26/05/1991','DD/MM/YYYY');
--cau5
SELECT last_name, salary
FROM s_emp
WHERE salary BETWEEN 1000 AND 2000;
--cau6
SELECT last_name || ' ' || first_name AS "Employee Name",
       salary AS "Monthly Salary"
FROM s_emp
WHERE dept_id IN (31, 42, 50)
  AND salary > 1350;
--cau7
SELECT last_name, start_date
FROM s_emp
WHERE TO_CHAR(start_date, 'YYYY') = '1991';
--cau8
SELECT last_name, first_name
FROM s_emp
WHERE id NOT IN (
    SELECT manager_id
    FROM s_emp
    WHERE manager_id IS NOT NULL
);
--cau9
SELECT name
FROM s_product
WHERE name LIKE 'Pro%'
ORDER BY name;
--cau10
SELECT name, short_desc
FROM s_product
WHERE LOWER(short_desc) LIKE '%bicycle%';
--cau11
SELECT short_desc
FROM s_product;
--cau12
SELECT last_name || ' ' || first_name || ' (' || title || ')' AS "Nhan vien"
FROM s_emp;
--bai3
--cau1
SELECT id,
       last_name || ' ' || first_name AS name,
       salary,
       salary * 1.15 AS "Luong tang 15%"
FROM s_emp;
--cau2
SELECT last_name || ' ' || first_name AS name,
       start_date,
       TO_CHAR(
           NEXT_DAY(ADD_MONTHS(start_date, 6), 'MONDAY'),
           'fmDdth "of" Month YYYY'
       ) AS "Ngay tang luong"
FROM s_emp;
--cau3
SELECT name
FROM s_product
WHERE LOWER(name) LIKE '%ski%';
--cau4
SELECT last_name || ' ' || first_name AS name,
       ROUND(MONTHS_BETWEEN(SYSDATE, start_date)) AS "So thang lam viec"
FROM s_emp
ORDER BY ROUND(MONTHS_BETWEEN(SYSDATE, start_date));
--cau5
SELECT COUNT(DISTINCT manager_id) AS "So nguoi quan ly"
FROM s_emp
WHERE manager_id IS NOT NULL;
--cau6
SELECT MAX(total) AS "Highest",
       MIN(total) AS "Lowest"
FROM s_ord;
--bai4
--cau1
SELECT p.name,
       p.id,
       i.quantity AS "ORDERED"
FROM s_product p, s_item i
WHERE p.id = i.product_id
  AND i.ord_id = 1;
--cau2
SELECT c.id AS "Ma khach hang",
       o.id AS "Ma don hang"
FROM s_customer c
LEFT JOIN s_ord o
ON c.id = o.customer_id
ORDER BY c.id;  
--cau3
SELECT o.customer_id,
       i.product_id,
       i.quantity
FROM s_ord o, s_item i
WHERE o.id = i.ord_id
  AND o.total > 100000;
--bài5
--cau1
SELECT manager_id,
       COUNT(*) AS "So nhan vien"
FROM s_emp
WHERE manager_id IS NOT NULL
GROUP BY manager_id;
--cau2
SELECT manager_id,
       COUNT(*) AS "So nhan vien"
FROM s_emp
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING COUNT(*) >= 20;
--cau3
SELECT r.id,
       r.name,
       COUNT(d.id) AS "So phong ban"
FROM s_region r, s_dept d
WHERE r.id = d.region_id
GROUP BY r.id, r.name;
--cau4
SELECT c.name,
       COUNT(o.id) AS "So don hang"
FROM s_customer c, s_ord o
WHERE c.id = o.customer_id
GROUP BY c.name;
--cau5
SELECT c.name
FROM s_customer c, s_ord o
WHERE c.id = o.customer_id
GROUP BY c.name
HAVING COUNT(o.id) = (
    SELECT MAX(COUNT(o.id))
    FROM s_customer c, s_ord o
    WHERE c.id = o.customer_id
    GROUP BY c.name
);
--cau6
SELECT c.name
FROM s_customer c, s_ord o
WHERE c.id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total) = (
    SELECT MAX(SUM(o.total))
    FROM s_customer c, s_ord o
    WHERE c.id = o.customer_id
    GROUP BY c.name
);
--bai6
--cau1
SELECT last_name, first_name, start_date
FROM s_emp
WHERE dept_id = (
    SELECT dept_id
    FROM s_emp
    WHERE first_name = 'Lan'
)
AND first_name <> 'Lan';
--cau2
SELECT id, last_name, first_name, userid
FROM s_emp
WHERE salary > (
    SELECT AVG(salary)
    FROM s_emp
);
--cau3
SELECT id, last_name, first_name
FROM s_emp
WHERE salary > (
    SELECT AVG(salary)
    FROM s_emp
)
AND (
    LOWER(first_name) LIKE '%l%'
    OR LOWER(last_name) LIKE '%l%'
);
--cau4
SELECT c.name
FROM s_customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM s_ord o
    WHERE o.customer_id = c.id
);