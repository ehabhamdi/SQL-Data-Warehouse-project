---Create Database 'Warehouse' 
	use master;
	Go
--Drop and recreate DATAWAREHOUSE if it exists

	if Exists 
		(select 1 
		 from sys.databases
		 where name ='DATAWAREHOUSE'
		)
	begin
		Alter database DATAWAREHOUSE set single_user with rollback immediate
		drop database DATAWAREHOUSE
	end


--create database
	CREATE DATABASE DATAWAREHOUSE;
	Go
	use DATAWAREHOUSE;
	Go
--create schemas
	create schema BRONZE;
	Go
	create schema Silver;
	Go
	create schema Gold;
	Go

