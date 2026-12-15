-- ============================================================================
-- proje: futbolcu ve performans veritabani (futbol_db)
-- aciklama: tablo yapilari, ornek veriler, veri temizleme ve analiz sorgulari
-- ============================================================================

create database if not exists futbol_db;
use futbol_db;

-- ============================================================================
-- 1. tablo yapilari (ddl)
-- ============================================================================

create table ulkeler (
  Ulke_ID int not null,
  Ulke_Adi varchar(50) default null,
  primary key (Ulke_ID)
) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;

create table takimlar (
  Takim_ID int not null,
  Takim_Adi varchar(50) not null,
  Takim_Sehri varchar(50) not null,
  Takim_Kurulus_Yili int default null,
  primary key (Takim_ID)
) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;

create table pozisyonlar (
  Pozisyon_ID int not null,
  Pozisyon_Adi varchar(50) not null,
  primary key (Pozisyon_ID)
) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;

create table futbolcular (
  Futbolcu_ID int not null,
  Futbolcu_Ad varchar(50) not null,
  Futbolcu_Soyad varchar(50) not null,
  Futbolcu_Dogum_Tarihi date default null,
  Forma_No int default null,
  Takim_ID int not null,
  Ulke_ID int not null,
  Pozisyon_ID int not null,
  Piyasa_Degeri decimal(10,2) default null,
  primary key (Futbolcu_ID),
  key Takim_ID (Takim_ID),
  key Ulke_ID (Ulke_ID),
  key Pozisyon_ID (Pozisyon_ID),
  constraint futbolcular_ibfk_1 foreign key (Takim_ID) references takimlar (Takim_ID),
  constraint futbolcular_ibfk_2 foreign key (Ulke_ID) references ulkeler (Ulke_ID),
  constraint futbolcular_ibfk_3 foreign key (Pozisyon_ID) references pozisyonlar (Pozisyon_ID)
) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;

create table istatistikler (
  Istatistik_ID int not null,
  Futbolcu_ID int not null,
  Sezon varchar(10) not null,
  Mac_Sayisi int not null default '0',
  Gol int not null default '0',
  Asist int not null default '0',
  primary key (Istatistik_ID),
  key FK_istatistikler_futbolcular (Futbolcu_ID),
  constraint FK_istatistikler_futbolcular foreign key (Futbolcu_ID) references futbolcular (Futbolcu_ID)
) engine=innodb default charset=utf8mb4 collate=utf8mb4_0900_ai_ci;

-- ============================================================================
-- 2. ornek veriler (dml)
-- ============================================================================

insert into ulkeler values
(100,'Arjantin'),(101,'Brezilya'),(102,'Almanya'),(103,'İtalya'),(104,'Fransa'),
(105,'İspanya'),(106,'Uruguay'),(107,'Portekiz'),(108,'İngiltere'),(109,'Amerika'),
(110,'İrlanda'),(111,'İskoçya'),(112,'Mısır'),(113,'Nijerya'),(114,'Senegal'),
(115,'Mali'),(116,'Türkiye'),(117,'Sırbistan'),(118,'Çekya'),(119,'Slovenya'),
(120,'Slovakya'),(121,'Cezayir'),(122,'Kamerun'),(123,'Yunanistan'),(124,'İsveç'),
(125,'İsviçre'),(126,'Norveç'),(127,'Finlandiya'),(128,'Danimarka'),(129,'Polonya'),
(130,'Belçika'),(131,'Hollanda'),(132,'Hırvatistan'),(133,'Galler'),(134,'Macaristan'),
(135,'Avusturya'),(136,'Kosova'),(137,'Kanada'),(138,'Meksika'),(139,'Bosna-Hersek'),
(140,'Güney Kore'),(141,'Japonya'),(142,'Fas'),(143,'Avustralya'),(144,'Ekvador'),
(145,'Venezuela'),(146,'Fildişi Sahili'),(147,'Kolombiya'),(148,'Gana'),(149,'Paraguay'),
(150,'Gürcistan');

insert into takimlar values
(1001,'Barcelona','Barselona',1899),(1002,'Real Madrid','Madrid',1902),(1003,'Manchester United','Manchester',1878),
(1004,'Fenerbahçe SK','İstanbul',1907),(1005,'Beşiktaş JK','İstanbul',1903),(1006,'Galatasaray SK','İstanbul',1905),
(1007,'Juventus FC','Torino',1897),(1008,'AC Milan','Milano',1899),(1009,'FC Internazionale Milan','Milano',1908),
(1010,'Paris Saint-Germain','Paris',1970),(1011,'Olympique Marsilya','Marsilya',1899),(1012,'Olympique Lyon','Lyon',1950),
(1013,'Liverpool','Liverpool',1892),(1014,'Manchester City','Manchester',1880),(1015,'Tottenham','Londra',1882),
(1016,'Chelsea','Londra',1905),(1017,'Arsenal','Londra',1886),(1018,'Aston Villa','Birmingham',1874),
(1019,'Newcastle United','Newcastle',1892),(1020,'SS Lazio','Roma',1900),(1021,'AS Roma','Roma',1927),
(1022,'SSC Napoli','Napoli',1926),(1023,'Atalanta','Bergamo',1907),(1024,'Atletico Madrid','Madrid',1903),
(1025,'Real Betis','Sevilla',1907),(1026,'Real Sociedad','San Sebastian',1909),(1027,'Sevilla','Sevilla',1890),
(1028,'Athletic Club','Bilbao',1898),(1029,'Santos','Santos',1912),(1030,'Inter Miami','Miami',2018),
(1031,'Al-Nassr','Riyad',1955),(1032,'Al-Hilal','Riyad',1957),(1033,'Al-Ittihad','Cidde',1927),
(1034,'Borussia Dortmund','Dortmund',1909),(1035,'Bayern München','Münih',1900),(1036,'Bayer Leverkusen','Leverkusen',1904),
(1037,'RB Leipzig','Leipzig',2009),(1038,'Sporting CP','Lizbon',1906),(1039,'FC Porto','Porto',1893),
(1040,'SL Benfica','Lizbon',1904),(1041,'AS Monaco','Monako',1924),(1042,'Lille OSC','Lille',1944),
(1043,'PSV','Eindhoven',1913),(1044,'Ajax','Amsterdam',1900),(1045,'Feyenoord','Rotterdam',1908),
(1046,'Brighton & Hove Albion','Brighton',1901),(1047,'Como','Como',1907),(1048,'Club Brugge','Brugge',1891),
(1049,'Union Saint-Gilloise','Brüksel',1897),(1050,'Celtic','Glasgow',1887),(1051,'Rangers','Glasgow',1872),
(1052,'Boca Juniors','Buenos Aires',1905),(1053,'River Plate','Buenos Aires',1901),(1054,'Flamengo','Rio de Janeiro',1895),
(1055,'Villarreal','Villarreal',1923),(1056,'Valencia','Valencia',1919),(1057,'Al-Ahli','Cidde',1937),
(1058,'Getafe','Getafe',1983),(1059,'ACF Fiorentina','Floransa',1926);

insert into pozisyonlar values
(1,'Kaleci'),(2,'Sağ Bek'),(3,'Stoper'),(4,'Sol Bek'),(5,'Defansif Orta Saha'),
(6,'Orta Saha'),(7,'Ofansif Orta Saha'),(8,'Sağ Kanat'),(9,'Sol Kanat'),
(10,'Forvet Arkası'),(11,'Forvet');

insert into futbolcular values
(201,'Lionel','Messi','1987-06-24',10,1030,100,8,15.00),
(202,'Cristiano','Ronaldo','1985-02-05',7,1031,107,11,10.00),
(203,'da Silva Santos Junior','Neymar','1992-02-05',10,1029,101,10,8.00),
(204,'Erling','Haaland','2000-07-21',9,1014,126,11,220.00),
(205,'Lamine','Yamal','2007-07-13',10,1001,105,8,220.00),
(206,'Kylian','Mbappe','1998-12-20',10,1002,104,11,200.00),
(207,'Michael','Olise','2001-12-12',17,1035,104,8,170.00),
(208,'Jude','Bellingham','2003-06-29',5,1002,108,7,160.00),
(209,'Pedri','Gonzalez','2002-11-25',8,1001,105,6,150.00),
(210,'Vinicius','Junior','2000-07-12',7,1002,101,9,140.00),
(211,'Vitinha','Ferreira','2000-02-13',17,1010,107,5,140.00),
(212,'Khvicha','Kvaratskhelia','2001-02-12',7,1010,150,9,140.00),
(213,'Joao','Neves','2004-09-27',87,1010,107,6,140.00),
(214,'Declan','Rice','1999-01-14',41,1017,108,6,120.00),
(215,'Julian','Alvarez','2000-01-30',19,1024,100,11,110.00),
(216,'Desire','Doue','2005-06-03',14,1010,104,8,120.00),
(217,'Bukayo','Saka','2001-09-05',7,1017,108,8,110.00),
(218,'Morgan','Rogers','2002-07-26',27,1018,108,7,120.00),
(219,'Elliot','Anderson','2002-11-06',5,1014,108,7,120.00),
(220,'Ousmane','Dembele','1997-05-15',10,1010,104,11,90.00),
(221,'Dominik','Szoboszlai','2000-10-25',8,1013,134,7,100.00),
(222,'William','Saliba','2001-03-24',2,1017,104,3,100.00),
(223,'Cole','Palmer','2002-05-06',10,1016,108,7,110.00),
(224,'Jamal','Musiala','2003-02-26',42,1035,102,7,80.00),
(225,'Florian','Wirtz','2003-05-03',7,1013,102,7,85.00),
(226,'Fermin','Lopez','2003-05-11',16,1001,105,7,110.00),
(227,'Enzo','Fernandez','2001-01-17',8,1014,100,6,120.00),
(228,'Moises','Caicedo','2001-11-02',25,1016,144,5,100.00),
(229,'Pau','Cubarsi','2007-01-22',5,1001,105,3,100.00),
(230,'Federico','Valverde','1998-07-22',8,1002,106,6,90.00),
(231,'Rayan','Cherki','2003-08-17',10,1014,104,7,90.00),
(232,'Bradley','Barcola','2002-09-02',29,1013,104,9,90.00),
(233,'Aleksandar','Pavlovic','2004-05-03',45,1035,102,5,90.00),
(234,'Yan','Diomande','2006-07-14',25,1002,146,8,120.00),
(235,'Alexander','Isak','1999-09-21',9,1013,124,11,85.00),
(236,'Lautaro','Martinez','1997-08-27',10,1009,100,11,85.00),
(237,'Sandro','Tonali','2000-05-08',8,1019,103,5,90.00),
(238,'Achraf','Hakimi','1998-11-04',2,1010,142,2,80.00),
(239,'Ryan','Gravenberch','2002-05-16',38,1013,131,5,75.00),
(240,'Anthony','Gordon','2001-02-24',17,1001,108,9,80.00),
(241,'Antoine','Semenyo','2000-01-07',42,1014,148,8,80.00),
(242,'Nuno','Mendes','2002-06-19',25,1010,107,4,80.00),
(243,'Joao','Pedro','2001-09-26',20,1016,101,11,100.00),
(244,'Willian','Pacho','2001-10-16',51,1010,144,3,80.00),
(245,'Hugo','Ekitike','2002-06-20',22,1013,104,11,80.00),
(246,'Warren','Zaire-Emery','2006-03-08',33,1010,104,6,80.00),
(247,'Nico','Paz','2004-09-08',79,1047,100,7,80.00),
(248,'Arda','Güler','2005-02-25',15,1002,116,7,110.00),
(249,'Estevao','Willian','2007-04-24',41,1016,101,8,80.00),
(250,'Ayyoub','Bouaddi','2007-10-05',32,1014,104,6,80.00),
(251,'Dayot','Upamecano','1998-10-27',2,1035,104,3,75.00),
(252,'Kenan','Yıldız','2005-05-04',10,1007,116,9,75.00),
(253,'Hakan','Çalhanoğlu','1994-02-08',20,1009,116,6,28.00),
(254,'Ferdi','Kadıoğlu','1999-10-07',24,1046,116,4,30.00),
(255,'Bryan','Mbeumo','1999-08-07',19,1003,122,8,70.00),
(256,'Martin','Zubimendi','1999-02-02',36,1017,105,5,75.00),
(257,'İsmail','Yüksek','1999-01-26',5,1004,116,5,20.00),
(258,'Mert','Günok','1989-03-01',34,1004,116,1,2.00),
(259,'Altay','Bayındır','1998-04-14',1,1003,116,1,4.00),
(260,'Orkun','Kökçü','2000-12-29',10,1005,116,6,25.00),
(261,'Zeki','Çelik','1996-02-17',2,1007,116,6,14.00),
(262,'Barış Alper','Yılmaz','2000-05-23',53,1006,116,9,25.00),
(263,'Abdülkerim','Bardakçı','1994-09-07',3,1006,116,3,15.00),
(264,'Mert','Müldür','1999-04-03',18,1004,116,2,10.00),
(265,'Salih','Özcan','1998-01-11',5,1005,116,5,12.00),
(266,'Uğurcan','Çakır','1996-04-05',1,1006,116,1,20.00),
(267,'Luka','Modric','1985-09-09',14,1008,132,6,3.00),
(268,'Manuel','Neuer','1986-03-27',1,1035,102,1,3.00),
(269,'Ngolo','Kante','1991-03-29',91,1004,104,5,8.00),
(270,'Karim','Benzema','1987-12-19',9,1032,104,11,5.00),
(271,'Victor','Osimhen','1998-12-29',45,1006,113,11,75.00),
(272,'Virgil','Van Dijk','1991-07-08',4,1013,131,3,25.00),
(273,'Nicolas','Otamendi','1988-02-12',30,1053,100,3,2.00),
(274,'Wojciech','Szczesny','1990-04-18',25,1001,129,1,2.00),
(275,'Ivan','Perisic','1989-02-02',5,1043,132,9,2.00),
(276,'James','Milner','1986-01-04',20,1046,108,6,0.50),
(277,'Sadio','Mane','1992-04-10',10,1031,114,9,12.00),
(278,'Paulo','Dybala','1993-11-15',21,1021,100,10,10.00),
(279,'Mason','Greenwood','2001-10-01',10,1004,108,8,60.00),
(280,'Cristian','Romero','1998-04-27',17,1024,100,3,50.00),
(281,'Xavi','Simons','2003-04-21',7,1015,131,7,50.00),
(282,'Mohammed','Kudus','2000-08-02',20,1015,148,8,45.00),
(283,'Mattia','Zaccagni','1995-06-16',20,1020,103,9,8.00),
(284,'Ademola','Lookman','1997-10-20',11,1023,113,9,40.00),
(285,'Marten','de Roon','1991-03-29',15,1023,131,5,8.00),
(286,'Isco','Alarcon','1992-04-21',22,1025,105,7,10.00),
(287,'Antony','Santos','2000-02-24',7,1025,101,8,30.00),
(288,'Mikel','Oyarzabal','1997-04-21',10,1026,105,9,50.00),
(289,'Takefusa','Kubo','2001-06-04',14,1026,141,8,35.00),
(290,'Nemanja','Gudelj','1991-11-16',6,1058,117,5,3.00),
(291,'Nico','Williams','2002-07-12',10,1028,105,9,55.00),
(292,'Unai','Simon','1997-06-11',1,1028,105,1,35.00),
(293,'Alejandro','Grimaldo','1995-09-20',20,1023,105,4,30.00),
(294,'Francisco','Trincao','1999-12-29',17,1057,107,8,30.00),
(295,'Pedro','Gonçalves','1998-06-28',8,1059,107,7,25.00),
(296,'Folarin','Balogun','2001-07-03',9,1041,109,11,30.00),
(297,'Takumi','Minamino','1995-01-16',18,1041,141,7,6.00),
(298,'Brian','Brobbey','2002-03-23',9,1044,131,11,30.00),
(299,'Ayase','Ueda','1998-08-28',9,1024,141,11,25.00),
(300,'Hans','Vanaken','1992-08-24',20,1048,130,7,10.00),
(301,'Promise','David','2001-06-03',9,1046,137,11,15.00),
(302,'Jonathan','David','2000-01-14',15,1023,137,11,30.00),
(303,'Callum','McGregor','1993-06-14',42,1050,111,6,1.00),
(304,'Leandro','Paredes','1994-06-29',5,1052,100,5,5.00),
(305,'Marcos','Acuna','1991-10-22',3,1053,100,4,2.00),
(306,'Giorgian','de Arrascaeta','1994-06-01',10,1054,106,7,15.00),
(307,'Casemiro','Carlos','1992-02-23',8,1030,101,5,6.00),
(308,'De Paul','Rodrigo','1994-05-24',6,1030,100,6,14.00),
(309,'Martinelli','Gabriel','2001-08-16',11,1032,101,8,45.00),
(310,'Lukaku','Romelo','1993-05-13',9,1004,130,11,6.00);

insert into istatistikler values
(500,201,'2026-2027',22,17,8),(501,202,'2026-2027',17,11,0),(502,203,'2026-2027',31,12,9),
(503,204,'2026-2027',20,18,0),(504,205,'2026-2027',19,15,15),(505,206,'2026-2027',22,22,5),
(506,207,'2026-2027',19,15,7),(507,208,'2026-2027',21,8,5),(508,209,'2026-2027',21,1,5),
(509,210,'2026-2027',17,3,3),(510,211,'2026-2027',19,3,3),(511,212,'2026-2027',11,2,1),
(512,213,'2026-2027',16,1,2),(513,214,'2026-2027',20,1,7),(514,215,'2026-2027',18,4,7),
(515,216,'2026-2027',15,6,4),(516,217,'2026-2027',11,4,1),(517,218,'2026-2027',17,6,5),
(518,219,'2026-2027',21,2,2),(519,220,'2026-2027',15,6,7),(520,221,'2026-2027',17,5,2),
(521,222,'2026-2027',2,0,0),(522,223,'2026-2027',16,5,3),(523,224,'2026-2027',6,2,1),
(524,225,'2026-2027',21,6,6),(525,226,'2026-2027',19,10,8),(526,227,'2026-2027',20,4,1),
(527,228,'2026-2027',11,1,1),(528,229,'2026-2027',17,0,2),(529,230,'2026-2027',21,4,3),
(530,231,'2026-2027',20,8,3),(531,232,'2026-2027',20,4,5),(532,233,'2026-2027',19,5,3),
(533,234,'2026-2027',22,5,6),(534,235,'2026-2027',20,10,1),(535,236,'2026-2027',13,8,4),
(536,237,'2026-2027',13,0,1),(537,238,'2026-2027',18,3,4),(538,239,'2026-2027',12,0,1),
(539,240,'2026-2027',21,6,5),(540,241,'2026-2027',13,2,3),(541,242,'2026-2027',11,0,1),
(542,243,'2026-2027',7,5,3),(543,244,'2026-2027',18,1,0),(544,245,'2026-2027',0,0,0),
(545,246,'2026-2027',19,0,2),(546,247,'2026-2027',20,7,9),(547,248,'2026-2027',20,5,10),
(548,249,'2026-2027',13,2,0),(549,250,'2026-2027',16,1,3),(550,251,'2026-2027',17,5,0),
(551,252,'2026-2027',1,0,0),(552,253,'2026-2027',14,3,0),(553,254,'2026-2027',15,0,1),
(554,255,'2026-2027',21,4,2),(555,256,'2026-2027',12,0,1),(556,257,'2026-2027',20,0,0),
(557,258,'2026-2027',4,0,0),(558,259,'2026-2027',2,0,0),(559,260,'2026-2027',14,4,5),
(560,261,'2026-2027',15,2,1),(561,262,'2026-2027',19,7,2),(562,263,'2026-2027',16,2,0),
(563,264,'2026-2027',12,0,0),(564,265,'2026-2027',19,0,2),(565,266,'2026-2027',19,0,0),
(566,267,'2026-2027',15,0,2),(567,268,'2026-2027',9,0,0),(568,269,'2026-2027',23,0,0),
(569,270,'2026-2027',3,1,0),(570,271,'2026-2027',11,10,3),(571,272,'2026-2027',20,0,0),
(572,273,'2026-2027',21,0,0),(573,274,'2026-2027',1,0,0),(574,275,'2026-2027',18,4,1),
(575,276,'2026-2027',22,1,1),(576,277,'2026-2027',19,3,8),(577,278,'2026-2027',13,0,4),
(578,279,'2026-2027',25,14,6),(579,280,'2026-2027',8,1,0),(580,281,'2026-2027',0,0,0),
(581,282,'2026-2027',14,1,3),(582,283,'2026-2027',13,3,7),(583,284,'2026-2027',15,2,1),
(584,285,'2026-2027',15,1,0),(585,286,'2026-2027',21,5,4),(586,287,'2026-2027',22,1,2),
(587,288,'2026-2027',20,3,8),(588,289,'2026-2027',13,1,1),(589,290,'2026-2027',16,1,0),
(590,291,'2026-2027',14,3,2),(591,292,'2026-2027',15,0,0),(592,293,'2026-2027',21,8,3),
(593,294,'2026-2027',22,7,4),(594,295,'2026-2027',12,1,2),(595,296,'2026-2027',11,4,1),
(596,297,'2026-2027',9,0,1),(597,298,'2026-2027',10,3,0),(598,299,'2026-2027',15,10,1),
(599,300,'2026-2027',21,4,3),(600,301,'2026-2027',8,1,1),(601,302,'2026-2027',17,5,3),
(602,303,'2026-2027',23,3,1),(603,304,'2026-2027',26,2,4),(604,305,'2026-2027',17,1,1),
(605,306,'2026-2027',26,4,5),(606,307,'2026-2027',24,4,2),(607,308,'2026-2027',22,3,6),
(608,309,'2026-2027',12,9,0),(609,310,'2026-2027',21,1,3);

-- ============================================================================
-- 3. veri temizleme, butunluk ve tip donusumu sorgulari
-- ============================================================================

-- piyasa degeri sutununda sayisal format disindaki kayitlari kontrol etme
select Futbolcu_ID, Piyasa_Degeri
from futbolcular
where Piyasa_Degeri not regexp '^[0-9]+(\.[0-9]+)?$';

-- metinsel 'M' ifadelerini ve virgulleri temizleyip decimal(10,2) tipine donusturme
set SQL_SAFE_UPDATES = 0;
update futbolcular set Piyasa_Degeri = replace(Piyasa_Degeri, 'M', '');
update futbolcular set Piyasa_Degeri = replace(trim(Piyasa_Degeri), ',', '.');
set SQL_SAFE_UPDATES = 1;

alter table futbolcular modify Piyasa_Degeri decimal(10,2);

-- foreign key kontrolu (gerekirse)
-- alter table istatistikler add constraint FK_istatistikler_futbolcular foreign key (Futbolcu_ID) references futbolcular (Futbolcu_ID);

-- referans butunlugu kontrolu (ornek silme testi)
-- delete from ulkeler where Ulke_ID = 100;

-- ============================================================================
-- 4. temel listeleme ve analiz sorgulari (dql)
-- ============================================================================

-- tablolari goruntuleme
select * from futbolcular;
select * from istatistikler;
select * from ulkeler;
select * from takimlar;
select * from pozisyonlar;

-- 1. en cok gol atan ilk 10 futbolcu
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi,
sum(istatistikler.Gol) as Toplam_Gol, sum(istatistikler.Asist) as Toplam_Asist
from futbolcular
inner join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
inner join istatistikler on futbolcular.Futbolcu_ID = istatistikler.Futbolcu_ID
group by futbolcular.Futbolcu_ID, futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi
order by Toplam_Gol desc
limit 10;

-- 2. en cok asist yapan ilk 10 futbolcu
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi,
sum(istatistikler.Gol) as Toplam_Gol, sum(istatistikler.Asist) as Toplam_Asist
from futbolcular
inner join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
inner join istatistikler on futbolcular.Futbolcu_ID = istatistikler.Futbolcu_ID
group by futbolcular.Futbolcu_ID, futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi
order by Toplam_Asist desc
limit 10;

-- 3. forvet mevkisindeki futbolcularin listesi
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi, pozisyonlar.Pozisyon_Adi, futbolcular.Piyasa_Degeri
from futbolcular
inner join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
left join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
where pozisyonlar.Pozisyon_Adi = 'Forvet'
order by futbolcular.Futbolcu_Ad asc;

-- 4. stoper mevkisindeki futbolcularin listesi
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi, pozisyonlar.Pozisyon_Adi, futbolcular.Piyasa_Degeri
from futbolcular
inner join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
left join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
where pozisyonlar.Pozisyon_Adi = 'Stoper'
order by futbolcular.Futbolcu_Ad asc;

-- 5. kanat oyuncularinin listesi
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi, pozisyonlar.Pozisyon_Adi, futbolcular.Piyasa_Degeri
from futbolcular
inner join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
left join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
where pozisyonlar.Pozisyon_Adi in ('Sol Kanat', 'Sağ Kanat') or pozisyonlar.Pozisyon_Adi like '%Kanat%'
order by pozisyonlar.Pozisyon_Adi, futbolcular.Futbolcu_Ad asc;

-- 6. gol katkisi en yuksek ilk 15 forvet oyuncusu
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi,
sum(istatistikler.Gol) as Toplam_Gol, sum(istatistikler.Asist) as Toplam_Asist, (sum(istatistikler.Gol) + sum(istatistikler.Asist)) as Gol_Katkisi
from futbolcular
inner join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
inner join istatistikler on futbolcular.Futbolcu_ID = istatistikler.Futbolcu_ID
left join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
where pozisyonlar.Pozisyon_Adi = 'Forvet'
group by futbolcular.Futbolcu_ID, futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi
order by Gol_Katkisi desc, Toplam_Gol desc
limit 15;

-- 7. gol katkisi en yuksek ilk 15 kanat oyuncusu
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi,
sum(istatistikler.Gol) as Toplam_Gol, sum(istatistikler.Asist) as Toplam_Asist, (sum(istatistikler.Gol) + sum(istatistikler.Asist)) as Gol_Katkisi
from futbolcular
inner join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
inner join istatistikler on futbolcular.Futbolcu_ID = istatistikler.Futbolcu_ID
left join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
where pozisyonlar.Pozisyon_Adi in ('Sol Kanat', 'Sağ Kanat') or pozisyonlar.Pozisyon_Adi like '%Kanat%'
group by futbolcular.Futbolcu_ID, futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi
order by Gol_Katkisi desc, Toplam_Gol desc
limit 15;

-- 8. piyasa degeri en yuksek ilk 10 futbolcu
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, takimlar.Takim_Adi, pozisyonlar.Pozisyon_Adi, futbolcular.Piyasa_Degeri
from futbolcular
left join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
left join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
where futbolcular.Piyasa_Degeri is not null
order by futbolcular.Piyasa_Degeri desc
limit 10;

-- 9. takimlara gore en dusuk ve en yuksek piyasa degerleri
select takimlar.Takim_Adi, min(futbolcular.Piyasa_Degeri) as En_Dusuk, max(futbolcular.Piyasa_Degeri) as En_Yuksek
from futbolcular
inner join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
group by takimlar.Takim_Adi
order by En_Yuksek desc;

-- 10. ulkelere gore futbolcu sayisi
select ulkeler.Ulke_Adi, count(futbolcular.Futbolcu_ID) as Futbolcu_Sayisi
from futbolcular
inner join ulkeler on futbolcular.Ulke_ID = ulkeler.Ulke_ID
group by ulkeler.Ulke_Adi
order by Futbolcu_Sayisi desc;

-- 11. pozisyonlara gore ortalama piyasa degeri
select pozisyonlar.Pozisyon_Adi, round(avg(futbolcular.Piyasa_Degeri), 2) as Ortalama_Deger
from futbolcular
inner join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
group by pozisyonlar.Pozisyon_Adi
order by Ortalama_Deger desc;

-- 12. 3'ten fazla futbolcusu bulunan takimlar
select takimlar.Takim_Adi, count(futbolcular.Futbolcu_ID) as Futbolcu_Sayisi
from futbolcular
inner join takimlar on futbolcular.Takim_ID = takimlar.Takim_ID
group by takimlar.Takim_Adi
having count(futbolcular.Futbolcu_ID) > 3
order by Futbolcu_Sayisi asc;

-- 13. futbolcusu bulunan benzersiz ulkeler
select distinct ulkeler.Ulke_Adi
from futbolcular
inner join ulkeler on futbolcular.Ulke_ID = ulkeler.Ulke_ID
order by ulkeler.Ulke_Adi;

-- 14. piyasa degeri 60 ile 120 arasinda olan futbolcular
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, futbolcular.Piyasa_Degeri
from futbolcular
where futbolcular.Piyasa_Degeri between 60 and 120
order by futbolcular.Piyasa_Degeri desc;

-- 15. orta saha disindaki pozisyonlardaki futbolcular
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, pozisyonlar.Pozisyon_Adi
from futbolcular
inner join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
where pozisyonlar.Pozisyon_Adi not like '%Orta Saha%'
order by pozisyonlar.Pozisyon_Adi;

-- 16. tum ulkeler ve futbolcularin birlesimi
select ulkeler.Ulke_Adi, futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad
from ulkeler
left join futbolcular on ulkeler.Ulke_ID = futbolcular.Ulke_ID
union
select ulkeler.Ulke_Adi, futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad
from ulkeler
right join futbolcular on ulkeler.Ulke_ID = futbolcular.Ulke_ID;

-- 17. piyasa degeri 80'den buyuk forvetler
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, pozisyonlar.Pozisyon_Adi, futbolcular.Piyasa_Degeri
from futbolcular
inner join pozisyonlar on futbolcular.Pozisyon_ID = pozisyonlar.Pozisyon_ID
where pozisyonlar.Pozisyon_Adi = 'Forvet' and futbolcular.Piyasa_Degeri > 80
order by futbolcular.Piyasa_Degeri desc;

-- 18. 2002 ve sonrasi dogumlu futbolcular
select futbolcular.Futbolcu_Ad, futbolcular.Futbolcu_Soyad, futbolcular.Futbolcu_Dogum_Tarihi,
year(futbolcular.Futbolcu_Dogum_Tarihi) as Dogum_Yili
from futbolcular
where year(futbolcular.Futbolcu_Dogum_Tarihi) >= 2002
order by futbolcular.Futbolcu_Dogum_Tarihi desc;