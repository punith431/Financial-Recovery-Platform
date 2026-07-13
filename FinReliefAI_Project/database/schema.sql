
CREATE TABLE Users(
 user_id BIGINT PRIMARY KEY AUTO_INCREMENT,
 name VARCHAR(100),
 email VARCHAR(150) UNIQUE,
 password VARCHAR(255),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Loans(
 loan_id BIGINT PRIMARY KEY AUTO_INCREMENT,
 user_id BIGINT,
 loan_type VARCHAR(50),
 loan_amount DECIMAL(12,2),
 outstanding_amount DECIMAL(12,2),
 interest_rate DECIMAL(5,2),
 due_date DATE,
 FOREIGN KEY(user_id) REFERENCES Users(user_id)
);

CREATE TABLE Financial_Profiles(
 profile_id BIGINT PRIMARY KEY AUTO_INCREMENT,
 user_id BIGINT UNIQUE,
 monthly_income DECIMAL(12,2),
 monthly_expenses DECIMAL(12,2),
 existing_debts DECIMAL(12,2),
 financial_health_score INT,
 FOREIGN KEY(user_id) REFERENCES Users(user_id)
);
