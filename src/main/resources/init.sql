-- 创建数据库
CREATE DATABASE IF NOT EXISTS taungou DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE taungou;

-- 用户表
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    role INT DEFAULT 0 COMMENT '0:普通用户, 1:商家, 2:管理员',
    status INT DEFAULT 0 COMMENT '0:正常, 1:禁用',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 商家表
DROP TABLE IF EXISTS merchants;
CREATE TABLE merchants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    store_name VARCHAR(100) NOT NULL,
    description TEXT,
    address VARCHAR(255),
    contact VARCHAR(50),
    status INT DEFAULT 0 COMMENT '0:待审核, 1:已审核, 2:拒绝',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 商品表
DROP TABLE IF EXISTS products;
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    original_price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    sold INT DEFAULT 0,
    image VARCHAR(255),
    category VARCHAR(50),
    status INT DEFAULT 0 COMMENT '0:待审核, 1:上架, 2:下架, 3:拒绝',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    end_time DATETIME,
    FOREIGN KEY (merchant_id) REFERENCES merchants(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 订单表
DROP TABLE IF EXISTS orders;
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_no VARCHAR(50) NOT NULL UNIQUE,
    user_id INT NOT NULL,
    merchant_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    status INT DEFAULT 0 COMMENT '0:待支付, 1:已支付, 2:已完成, 3:已取消',
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    pay_time DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (merchant_id) REFERENCES merchants(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 留言表
DROP TABLE IF EXISTS messages;
CREATE TABLE messages (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 公告表
DROP TABLE IF EXISTS announcements;
CREATE TABLE announcements (
    id INT PRIMARY KEY AUTO_INCREMENT,
    merchant_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    create_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (merchant_id) REFERENCES merchants(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 插入测试数据：管理员账号
INSERT INTO users (username, password, email, phone, role, status) 
VALUES ('admin', '123456', 'admin@taungou.com', '13800138000', 2, 0);

-- 插入测试数据：普通用户
INSERT INTO users (username, password, email, phone, role, status) 
VALUES ('user1', '123456', 'user1@taungou.com', '13800138001', 0, 0);

INSERT INTO users (username, password, email, phone, role, status) 
VALUES ('merchant1', '123456', 'merchant1@taungou.com', '13800138002', 1, 0);

-- 插入测试数据：商家
INSERT INTO merchants (user_id, store_name, description, address, contact, status) 
VALUES (3, '美味餐厅', '正宗本地美食，欢迎品尝', '北京市朝阳区建国路88号', '010-88888888', 1);

-- 插入测试数据：商品
INSERT INTO products (merchant_id, name, description, price, original_price, stock, sold, image, category, status) 
VALUES (1, '双人豪华套餐', '包含招牌菜、汤品、主食、甜品各两份，超值优惠！', 99.00, 198.00, 50, 120, '', '美食', 1);

INSERT INTO products (merchant_id, name, description, price, original_price, stock, sold, image, category, status) 
VALUES (1, '家庭聚餐套餐', '适合4-6人家庭聚餐，包含8道特色菜', 288.00, 488.00, 30, 85, '', '美食', 1);

INSERT INTO products (merchant_id, name, description, price, original_price, stock, sold, image, category, status) 
VALUES (1, '单人午餐套餐', '工作日午餐特惠，主食+汤品+小菜', 29.90, 49.90, 100, 200, '', '美食', 1);

-- 插入测试数据：公告
INSERT INTO announcements (merchant_id, title, content) 
VALUES (1, '新店开业优惠', '新店开业，全场8折优惠，限时抢购！');

INSERT INTO announcements (merchant_id, title, content) 
VALUES (1, '周末特别活动', '周末到店消费满200减50，欢迎光临！');

-- 插入测试数据：留言
INSERT INTO messages (user_id, content) 
VALUES (2, '这里的团购真便宜，已经买过好几次了！');

INSERT INTO messages (user_id, content) 
VALUES (1, '商家服务很好，商品质量也不错，继续支持！');
