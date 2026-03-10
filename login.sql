CREATE DATABASE login

USE login

CREATE TABLE users( 
	id INT PRIMARY KEY AUTO_INCREMENT, 
	username VARCHAR(20) NOT NULL UNIQUE, 
	password VARCHAR(20) NOT NULL 
);

CREATE PROCEDURE login (
	IN user_name VARCHAR(20), 
	IN pass_word VARCHAR(20)
)
BEGIN
	
	DECLARE total INT;
		
	SELECT COUNT(*) INTO total FROM users 
	WHERE username = user_name AND password = pass_word;
	
	IF total > 0 THEN
		SELECT 'LOGIN CORRETO' AS message;
	ELSE 
		SELECT 'USERNAME OU SENHA INCORRETOS' AS message;
	END IF;
	
END 

