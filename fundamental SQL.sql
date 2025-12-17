# FUNDAMENTAL DATABASAE SQL

#My SQL tidak sensitif terhadap huruf besar dan kecil
# membuat database
CREATE DATABASE music; 

# menjalankan database
USE music; 

# menghapus database
DROP DATABASE music;

# membuat tabel
# CONSTRAINT adalah syarat yang harus dipenuhi
# CHAR_LENGTH adalah panjang karakter
# REGEXP adalah regular expression 
CREATE TABLE branch
(
	BranchID VARCHAR(6) PRIMARY KEY, 
    BranchName VARCHAR(50) NOT NULL, 
    Address VARCHAR(100) NOT NULL, 
    Phone VARCHAR(16), 
    CONSTRAINT Checkbran1 CHECK(CHAR_LENGTH(BranchID)=5), # check panjang karakter branch id = 5
    CONSTRAINT Checkbran2 CHECK(BranchID REGEXP '^BR[0-9][0-9][0-9]$') 
    # check penulisan branch id BR... (. adalah angka dari 0-9)
);

CREATE TABLE musicinstype
(
	MusicInsTypeID VARCHAR(6) PRIMARY KEY, 
    MusicInsType VARCHAR(25) NOT NULL, 
    CONSTRAINT CheckMusicInsType1 CHECK(CHAR_LENGTH(MusicInsTypeID)=6), 
    CONSTRAINT CheckMusicInsType2 CHECK(MusicInsTypeID REGEXP 'MIT[0-9][0-9][0-9]')
); 

CREATE TABLE employee
(
	EmployeeID VARCHAR(6) PRIMARY KEY, 
    EmployeeName VARCHAR(50) NOT NULL, 
    Adress VARCHAR(100) NOT NULL, 
    Phone VARCHAR(13) NOT NULL, 
    Gender CHAR(1) NOT NULL, 
    DateofBirth DATETIME NOT NULL,
    Salary DECIMAL(10,2), # maksimal menyimpan digit angka 10 dan 2 adalah jumlah digit dibelakang koma yg bisa disimpan
    BranchID VARCHAR(6), 
    CONSTRAINT Checkemployee1 CHECK(CHAR_LENGTH(EmployeeID)=5), 
    CONSTRAINT Checkemployee2 CHECK(EmployeeID REGEXP 'EM[0-9][0-9][0-9]'), 
    CONSTRAINT Checkemployee3 CHECK(Gender IN ('M', 'F')),
    CONSTRAINT FK_employee_branch FOREIGN KEY (BranchID) REFERENCES branch(BranchID) ON UPDATE CASCADE ON DELETE SET NULL
); 
# FK (Foreign Key) adalah kolom yang menyatukan antar tabel
# VARCHAR (6) artinya menyimpan jumlah huruf sesuai yang kita isi dengan panjang karakter maksimal 6
# CHAR (7) artinya menyimpan jumlah karakter 7 (walaupun diisi cuma 3) akan tetap tersimpan 7
# Oleh karena itu, biasanya panjang karakter CHAR secukupnya aja
# arti constraint FK_employee_branch : kolom brachid yang ada di tabel employee akan di references (disambungkan) dengan tabel branch kolom branchid   
# arti on update cascade : jika branchid pada tabel branch diupdate maka kolom branchid pada tabel employee akan keupdate secara otomatis
# arti on delete set null  : jika branchid pada tabel branch dihapus maka kolom branchid pada tabel employee akan terhapus juga dan diset menjadi NULL

CREATE TABLE musicins
(
	MusicInsID VARCHAR(6) PRIMARY KEY, 
    MusicIns VARCHAR(25) NOT NULL, 
    Price DECIMAL (10,2) NOT NULL, 
    Stock INT NOT NULL, # INT adalah integer (bernilai bulat) 
    MusicInsTypeID VARCHAR(6), 
    CONSTRAINT CheckMusicIns1 CHECK(CHAR_LENGTH(MusicInsID)=5), 
    CONSTRAINT CheckMusicIns2 CHECK(MusicInsID REGEXP 'MI[0-9][0-9][0-9]'), 
    CONSTRAINT CheckMusicIns3 CHECK(Stock >= 0), 
    CONSTRAINT FK_musicins_musicinstype FOREIGN KEY (MusicInsTypeID) REFERENCES musicinstype(MusicInsTypeID) ON UPDATE CASCADE ON DELETE SET NULL
);

CREATE TABLE headertransaction
(
	TransactionID VARCHAR(6) PRIMARY KEY, 
    TransactionDate DATETIME NOT NULL, 
	EmployeeID VARCHAR(6) REFERENCES employee(employeeID) ON UPDATE CASCADE ON DELETE SET NULL, # membuat foreign key secara cepat
    CustomerName VARCHAR (50) NOT NULL, 
    CHECK (CHAR_LENGTH(TransactionID)=5), 
    CHECK (TransactionID REGEXP 'TR[0-9][0-9][0-9]')
);

CREATE TABLE detailtransaction
(
	TransactionID VARCHAR(6) REFERENCES headertransaction (TransactionID) ON UPDATE CASCADE ON DELETE CASCADE,  
	MusicInsID VARCHAR(6) REFERENCES musicins(MusicInsID) ON UPDATE CASCADE ON DELETE CASCADE, 
    Quantity INT NOT NULL, 
    PRIMARY KEY (TransactionID, MusicInsID)
);
# artinya ON DELETE CASCADE : jika transactionid pada tabel headertransaction dihapus maka transactionid pada detailtransaction akan terhapus

# melihat isi tabel
# * disebut asterik artinya semua
SELECT * FROM branch; 
SELECT * FROM detailtransaction; 
SELECT * FROM employee;
SELECT * FROM headertransaction;
SELECT * FROM musicins; 
SELECT * FROM musicinstype;
    
# menginput data
# menginput data ke tabel branch
# urutan penulisan seusai dengan urutan kolom pada tabel
INSERT INTO branch VALUES ('BR001','Cabang Merdeka','Jl. Gang Merdeka No. 17','021-7771234');
INSERT INTO branch VALUES ('BR002','Cabang Sejahtera','Jl. Sejahtera Sehat Selalu No. 88','022-2008972');
INSERT INTO branch VALUES ('BR003','Cabang Adil','Jl. Adil No. 33','021-8983234');
INSERT INTO branch VALUES ('BR004','Cabang Makmur','Jl. Gang Makmur No. 12','021-6526321');
INSERT INTO branch VALUES ('BR005','Cabang Damai','Jl. Damai Aman Sentosa No. 45','044-8989898');

INSERT INTO employee VALUES ('EM001','Kikis Sabrina Mona','Jl. Putar-Putar No. 8','022-1239995','F','1989-03-21','3500000','BR001');
INSERT INTO employee VALUES ('EM002','Marlene Martani','Jl. Gajebo No. 32','022-5675542','F','1988-06-14','4250000','BR002');
INSERT INTO employee VALUES ('EM003','Rakhmat Suryahadi','Gang Gansing No. 19','021-3451232','M','1988-01-30','3670000','BR002');
INSERT INTO employee VALUES ('EM004','Suhandi','Jl. Pintu Lima No. 5','022-4519377','M','1985-02-10','5600000','BR001');
INSERT INTO employee VALUES ('EM005','Lisye Mareta Cahya','Jl. Gang Medan Merdeka No. 25','021-9798123','F','1986-12-12','5400000','BR001');
INSERT INTO employee VALUES ('EM006','Sofian Chandra','Jl. Putar-Putar No. 12','021-8763445','M','1987-12-11','5500000','BR005');
INSERT INTO employee VALUES ('EM007','William Salim','Jl. Pusing-Pusing No. 76','022-4859345','M','1987-08-14','5490000','BR005');
INSERT INTO employee VALUES ('EM008','William Wijaya','Jl. Gichung No. 10','022-7859123','M','1989-11-04','5590000','BR003');

INSERT INTO musicinstype VALUES ('MIT001','Guitar');
INSERT INTO musicinstype VALUES ('MIT002','Violin');
INSERT INTO musicinstype VALUES ('MIT003','Piano');
INSERT INTO musicinstype VALUES ('MIT004','Drum');
INSERT INTO musicinstype VALUES ('MIT005','Keyboard');

INSERT INTO musicins VALUES ('MI001','Yamaha CX-40','1150000','23','MIT001');
INSERT INTO musicins VALUES ('MI002','Yamaha KX-5000','5950000','12','MIT005');
INSERT INTO musicins VALUES ('MI003','Yamaha C-390','1250000','10','MIT001');
INSERT INTO musicins VALUES ('MI004','Excellent P-77','25700000','17','MIT003');
INSERT INTO musicins VALUES ('MI005','Board B-123','5650000','30','MIT005');
INSERT INTO musicins VALUES ('MI006','Pearl Q-300','9570000','26','MIT004');
INSERT INTO musicins VALUES ('MI007','Supernova X-23','4510000','56','MIT002');
INSERT INTO musicins VALUES ('MI008','Yamaha Grand X-1','49750000','12','MIT003');

INSERT INTO headertransaction VALUES ('TR001','2010-10-02 15:30:00.000','EM003','Veronica');
INSERT INTO headertransaction VALUES ('TR002','2010-10-15 09:50:00.000','EM008','Richard Parker');
INSERT INTO headertransaction VALUES ('TR003','2010-10-16 13:26:00.000','EM005','Steven Michael');
INSERT INTO headertransaction VALUES ('TR004','2010-11-22 10:55:00.000','EM004','Anabelle Setiawan Wati');
INSERT INTO headertransaction VALUES ('TR005','2010-11-25 15:30:00.000','EM003','Michelle Regina');
INSERT INTO headertransaction VALUES ('TR006','2010-12-13 08:23:00.000','EM001','Dian Sastro');
INSERT INTO headertransaction VALUES ('TR007','2010-12-13 18:19:00.000','EM001','Cathy');
INSERT INTO headertransaction VALUES ('TR008','2010-12-27 15:21:00.000','EM006','Stephanie Meyer');
INSERT INTO headertransaction VALUES ('TR009','2010-01-02 10:28:00.000','EM007','Michael J.');
INSERT INTO headertransaction VALUES ('TR010','2010-01-03 12:39:00.000','EM002','Arnold Swasana Segar');

INSERT INTO detailtransaction VALUES ('TR001','MI001','1');
INSERT INTO detailtransaction VALUES ('TR001','MI004','2');
INSERT INTO detailtransaction VALUES ('TR002','MI003','1');
INSERT INTO detailtransaction VALUES ('TR002','MI005','2');
INSERT INTO detailtransaction VALUES ('TR002','MI008','5');
INSERT INTO detailtransaction VALUES ('TR003','MI007','4');
INSERT INTO detailtransaction VALUES ('TR004','MI004','3');
INSERT INTO detailtransaction VALUES ('TR004','MI006','3');
INSERT INTO detailtransaction VALUES ('TR005','MI002','1');
INSERT INTO detailtransaction VALUES ('TR006','MI001','2');
INSERT INTO detailtransaction VALUES ('TR007','MI003','3');
INSERT INTO detailtransaction VALUES ('TR007','MI006','5');
INSERT INTO detailtransaction VALUES ('TR008','MI002','3');
INSERT INTO detailtransaction VALUES ('TR008','MI004','2');
INSERT INTO detailtransaction VALUES ('TR008','MI008','1');
INSERT INTO detailtransaction VALUES ('TR009','MI002','2');
INSERT INTO detailtransaction VALUES ('TR009','MI005','4');
INSERT INTO detailtransaction VALUES ('TR010','MI001','2');
INSERT INTO detailtransaction VALUES ('TR010','MI003','2');
INSERT INTO detailtransaction VALUES ('TR010','MI004','2');
INSERT INTO detailtransaction VALUES ('TR011','MI004','1');
INSERT INTO detailtransaction VALUES ('TR011','MI005','1');

# menghapus tabel
DROP TABLE branch;
DROP TABLE musicinstype;
DROP TABLE employee;
DROP TABLE headertransaction;
DROP TABLE musicins;
DROP TABLE detailtransaction;

# SELECT : untuk menampilkan data
# * (asteric) : untuk menampilkan semua data
SELECT * FROM branch;
SELECT * FROM detailtransaction; 
SELECT * FROM employee; 
SELECT * FROM musicins; 
SELECT * FROM headertransaction; 
SELECT * FROM musicinstype;

# jika ingin menampilkan sebagian kolom aja dari tabel
# urutan tampilan sesuai dengan urutan yang kita tulis
SELECT MusicIns, MusicInsTypeID FROM musicins; 
SELECT MusicInsTypeID, MusicIns FROM musicins;

# menampilkan kolom dengan data yang spesifik 
SELECT MusicInsID, Quantity FROM detailtransaction WHERE TransactionID = 'TR011';

# update data
UPDATE detailtransaction # update nama tabel
SET Quantity = 3  # kolom yang mau diubah
WHERE TransactionID = 'TR011' AND MusicInsID = 'MI005';  # dimana syaratnya...

# jika ingin mengupdate tanpa mengikutkan musicinsid 
UPDATE detailtransaction # update nama tabel
SET Quantity = 3  # kolom yang mau diubah
WHERE TransactionID = 'TR011';  # dimana syaratnya...

# menghapus data yang ada didalam tabel
DELETE FROM detailtransaction WHERE TransactionID ='TR011'; 

# mengupdate atau menghapus semua data sekaligus, safemodenya dimatika dulu
# menghapus semua data dari tabel 
DELETE FROM detailtransaction;
# update semua data pada tabel  
UPDATE detailtransaction
SET Quantity = 5;

# backup : untuk menyimpan database 
# server - data export - pilih database mana yang mau di backup - export progress - start export 
# filenya ada di : documents/dumps/Dump20251211 has finished

# restore : mengembalikan database
# 1. pindahkan folder yang diexport ke tempat yang lebih mudah dijangkau
# 2. server - data import - import from dump project folder - klik titik tiga - pilih folder 
# 3. sebelum import, pastikan sudah memiliki database yang akan digunakan

# tampilkan top 2 dari employeeid, employeename, gender dimana gender 'f'
SELECT EmployeeID, EmployeeName, Gender
FROM employee
WHERE Gender = 'F'
LIMIT 2; 

# tampilkan tabel employee dimana digit terakhir dari phone adalah kelipatan 5 
# dan salary lebih besar dari 4000000
SELECT * 
FROM employee
WHERE Salary > 4000000 AND RIGHT (Phone,1) % 5 - 0;

# buatlah view dengan nama view_1 lalu tampilkan tabel musicins dimana price 
# view itu adalah tabel subset sementara. Jika setelah ini kita menutup app maka tabelnya akan hilang
# antara 5000000 dan 10000000 dengan musicins diawali kata yamaha. 
# tampilkan view tesebut dan buat syntax untuk menghapus view tersebut 
# (CREATE VIEW, BETWEEN, LIKE)
CREATE VIEW view_1 AS 
SELECT * 
FROM musicins
WHERE Price BETWEEN 5000000 AND 10000000 AND musicins LIKE 'yamaha%'; -- 'yamaha%' artinya setelah kata yamaha boleh diikuti kata apapun
SELECT * 
FROM view_1;

# tampilkan branchemployee (branchemployee didapat dari nama depan employeename diganti dengan branchid dan employeename)
# dimana employeename memiliki minimal 3 kata (REPLACE, SUBSTRING, CHARINDEX, LIKE) 
SELECT CONCAT(BranchID, ' ', SUBSTRING(EmployeeName, LOCATE(' ', EmployeeName)+1)) AS BranchEmployee
FROM employee
WHERE EmployeeName LIKE '% % %';
# SUBSTRING : jika ingin mengambil nama belakang dari employeename
# LOCATE : letak yang mau diambil
# SUBSTRING : mengambil sebagian kata dari kolom apa ke kolom apa

# tampilkan brand (didapat dari kata pertama MusicIns), price (didapat dari price ditambah dengan Rp. didepannya), 
# stock, instrumentype (didapat dari musicinstype) (SUBSTRING, LOCATE, CAST)
SELECT SUBSTRING_INDEX(MusicIns, ' ', 1) AS Brand, 
CONCAT('Rp. ', Price) AS Price, Stock, MusicInsType
FROM musicins
JOIN musicinstype ON MusicIns.MusicInsTypeID = MusicInsType.MusicInsTypeID; 
# substring/substring_index(kolom yg mau diambil, yg dicari apa, kalo 1 yang diambil huruf sebelum spasi itu, kalo -1 huruf setelah spasi)
# JOIN musicinstype : dari tabel musicins join dengan tabel musicinstype 
# arti ON MusicIns.MusicInsTypeID = MusicInsType.MusicInsTypeID; : tabel musicins.MusicInsTypeID (nama tabel.nama kolom yg digunakan)
# lanjutan : MusicInsTypeID yang sama pada tabel musicinstype dan musicins akan digabungin datanya jadi satu
# JOIN : untuk menggabungkan beberapa tabel menjadi satu

# tampilkan employeename, employee gender(didapat dari gender), tanggal dengan format dd mm yyyy, customer name
# dimana gender merupakan 'Male' dan employeename memiliki 2 kata atau lebih 
# CONVERT, JOIN, LIKE, ORDER BY
SELECT EmployeeName, 
		CASE WHEN Gender = 'M' THEN 'Male' ELSE 'Female' END AS Employee_Gender, 
        DATE_FORMAT(TransactionDate, '%d %M %Y') AS TransactionDate, 
        CustomerName
FROM employee AS a
JOIN headertransaction AS b ON a.EmployeeID = b. EmployeeID
WHERE EmployeeName LIKE '% %' AND Gender = 'M'
ORDER BY EmployeeName; 
# ASC : mengurutkan dari kecil ke besar
# DESC : mengurutkan dari besar ke kecil

# tampilkan EmployeeID, EmployeeName, DateofBirth dengan format dd mm yyyy, CustomeName, Transaction 
# DateofBirth adalah bulan 'December'dan TransactionDate adalah tanggal 16
# DATE_FORMAT, JOIN, MONTHNAME
SELECT A.EmployeeID, A.EmployeeName, B.CustomerName,
DATE_FORMAT(A.DateofBirth, '%d %M %Y') AS DateofBirth,
DATE_FORMAT(B.TransactionDate, '%d %M %Y') AS TransactionDate
FROM employee AS A
JOIN headertransaction AS B ON A.EmployeeID = B.EmployeeID
WHERE MONTHNAME(DateofBirth) = 'December' AND DAYOFMONTH(TransactionDate) = 16;

# Tampilkan BranchName, EmployeeName dimana transaksi terjadi bulan Oktober dam Quantity lebih dari sama dengan 5
# EXIST, JOIN, MONTHNAME
SELECT BranchName, EmployeeName
FROM employee AS A
JOIN branch AS B ON B.BranchID = A.BranchID
WHERE EXISTS (
	SELECT *
	FROM headertransaction AS X
    JOIN detailtransaction AS Y ON Y.TransactionID = X.TransactionID
    WHERE MONTHNAME(TransactionDate) = 'October' 
    AND Quantity >= 5
    AND A.EmployeeID = X.EmployeeID
	);
    
# cara lain : 
SELECT BranchName, EmployeeName
FROM employee AS A
JOIN branch AS B ON B.BranchID = A.BranchID
JOIN headertransaction AS X ON X.EmployeeID = A.EmployeeID
JOIN detailtransaction AS Y ON Y.TransactionID = X.TransactionID
WHERE MONTHNAME (TransactionDate) = 'October'
AND Quantity >=5 
AND A.EmployeeID = X.EmployeeID;

# procedure adalah membuat fungsi sendiri untuk memudahkan dalam suatu hal yg kompleks 
# delimiter adalah coding untuk penutup procedure yang kita buat
# Buatlah store procedure untuk fungsi search yang menampilkan EmployeeName, Address, Phone, Gender
# Fungsi ini akan mencari keseluruh kolom inputan 
# CREATE PROCEDUR, LIKE, CONCAT
DELIMITER $$
CREATE PROCEDURE search (IN input VARCHAR(250)) -- dalam kurung disebut parameter/argumen
BEGIN 
	SELECT EmployeeName, Adress, Phone, Gender
    FROM employee
    WHERE EmployeeName LIKE CONCAT('%', input, '%')
    OR Adress LIKE CONCAT('%', input, '%')
    OR Phone LIKE CONCAT('%', input, '%');
END$$ 
DELIMITER ;

# jalankan prosedur
CALL search ('Ma'); # call nama procedure yang mau dicari apa

# menghapus prosedur
DROP PROCEDURE IF EXISTS search;

# buatlah store procedure dengan nama 'check_transaction' yang menampilkan data customername, 
# employeename, branchname, musicins, price berdasarkan transactionid yang diinput
DELIMITER $$
CREATE PROCEDURE check_transaction (IN TransactionID VARCHAR(10)) 
BEGIN 
	SELECT CustomerName, EmployeeName, BranchName, MusicIns, Price
	FROM musicins AS A
    JOIN detailtransaction AS B ON B.MusicInsID = A.MusicInsID
    JOIN headertransaction AS C ON C.TransactionID = B.TransactionID
    JOIN employee AS D ON D.EmployeeID = C.EmployeeID
    JOIN branch AS E ON E.BranchID = D.BranchID
	WHERE B.TransactionID LIKE TransactionID; 
END$$ 
DELIMITER ;

# jalankan prosedur
CALL check_transaction('TR001');

# menghapus prosedur
DROP PROCEDURE IF EXISTS check_transaction; 

# tampilkan data yang menunjukkan detail jumlah transaksi musicins per employee
SELECT COUNT(A.TransactionID) AS Jumlah_Transaksi,
    EmployeeName
FROM headertransaction AS A
JOIN employee AS B ON B.EmployeeID = A.EmployeeID
GROUP BY EmployeeName;
# jika ada codingan menggunakan aggregasi, harus menggunakan group by

# buatlah store procedure dengan nama 'Add Stock MusiIns' untuk menambah stock musicins
# jika stock yang diinput lebih kecil atau sama dengan 0, maka dimunculkan pesan 
# 'Stock yang di input harus lebih besar dari 0' 
DELIMITER $$
CREATE PROCEDURE add_stock_musicins (IN InputID VARCHAR (6), IN input_stock INT)
BEGIN 
	IF EXISTS (SELECT * FROM musicins WHERE MusicInsID = InputID) THEN
		IF input_stock <=0 THEN 
			SELECT 'Stock yg di input harus lebih besar dari 0';
		ELSE 
			UPDATE musicins SET Stock = Stock + input_stock WHERE MusicInsID = InputID;
		END IF; 
	ELSE
		SELECT 'Data tidak ditemukan/kode yang dimasukkan salah';
	END IF; 
END $$
DELIMITER ; 

CALL add_stock_musicins ('MI001', 2);

SELECT * FROM musicins; 

# buatlah store procedure dengan nama 'check_sale' untuk melihat MusicInsType
# apa saja yang terjual pada bulan tertentu beserta jumlah yang terjualnya
DELIMITER $$
CREATE PROCEDURE check_sale (IN input VARCHAR (10))
BEGIN
	SELECT A.MusicInstype, B.MusicIns, SUM(C.Quantity) AS Qty
    FROM musicinstype AS A
    JOIN musicins AS B ON B.MusicInsTypeID = A.MusicInstypeID
    JOIN detailtransaction AS C ON C.MusicInsID = B.MusicInsID
    JOIN headertransaction AS D ON D.TransactionID = C.TransactionID
    WHERE MONTHNAME(D.TransactionDate) = input
    GROUP BY A.MusicInsType, B.MusicIns;
END $$
DELIMITER ;

DROP PROCEDURE IF EXISTS check_sale; 

CALL check_sale ('December');

# buatlah store procedure dengan nama 'check_employee'
# yang berfungsi untuk memberikan informasi employeename, address, phone 
# date of birth dan branchname berdasarkan transactionid 
# jika transactionid tidak dimasukkan maka akan dimunculkan semua data employee yang ada 
DELIMITER $$
CREATE PROCEDURE check_employee(IN TransactionID VARCHAR(6))
BEGIN
	IF LENGTH(TransactionID) > 0 THEN 
		SELECT  C.EmployeeName, C.Adress, C.Phone, C.DateofBirth, D.BranchName
		FROM detailtransaction AS A
		JOIN headertransaction AS B ON B.TransactionID = A.TransactionID
		JOIN employee AS C ON C.EmployeeID = B.EmployeeID
		JOIN branch AS D ON D.BranchID = C.BranchID
		WHERE A.TransactionID = TransactionID; 
	ELSE 
		SELECT EmployeeName, Adress, Phone, DateofBirth
        FROM employee;
	END IF;
END$$
DELIMITER ;

DROP PROCEDURE IF EXISTS check_employee; 

CALL check_employee ('TR001');

CALL check_employee ('');
