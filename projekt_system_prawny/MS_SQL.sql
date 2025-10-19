IF OBJECT_ID('Kodeks', 'U') IS NOT NULL DROP TABLE Kodeks;
IF OBJECT_ID('Konstytucja', 'U') IS NOT NULL DROP TABLE Konstytucja;
IF OBJECT_ID('Panstwo', 'U') IS NOT NULL DROP TABLE Panstwo;
IF OBJECT_ID('Panstwo_Umowa', 'U') IS NOT NULL DROP TABLE Panstwo_Umowa;
IF OBJECT_ID('Partia', 'U') IS NOT NULL DROP TABLE Partia;
IF OBJECT_ID('Partia_Polityk', 'U') IS NOT NULL DROP TABLE Partia_Polityk;
IF OBJECT_ID('Podmiot', 'U') IS NOT NULL DROP TABLE Podmiot;
IF OBJECT_ID('Polityk', 'U') IS NOT NULL DROP TABLE Polityk;
IF OBJECT_ID('Polityk_Podmiot', 'U') IS NOT NULL DROP TABLE Polityk_Podmiot;
IF OBJECT_ID('Rozporzadzenie', 'U') IS NOT NULL DROP TABLE Rozporzadzenie;
IF OBJECT_ID('Umowa_miedzynarodowa', 'U') IS NOT NULL DROP TABLE Umowa_miedzynarodowa;
IF OBJECT_ID('Ustawa', 'U') IS NOT NULL DROP TABLE Ustawa;
IF OBJECT_ID('Ustawa_Rozporzadzenie', 'U') IS NOT NULL DROP TABLE Ustawa_Rozporzadzenie;
IF OBJECT_ID('Ustawa_Kodeks', 'U') IS NOT NULL DROP TABLE Ustawa_Kodeks;
IF OBJECT_ID('Ustawa_nadrzedna', 'U') IS NOT NULL DROP TABLE Ustawa_nadrzedna;
IF OBJECT_ID('Konstytucja_Ustawa_Umowa', 'U') IS NOT NULL DROP TABLE Konstytucja_Ustawa_Umowa;


-- tables
-- Table: Kodeks
CREATE TABLE Kodeks (
    id_kodeks int  NOT NULL,
    nazwa varchar(64)  NOT NULL,
    CONSTRAINT Kodeks_pk PRIMARY KEY (id_kodeks)
) ;

INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (1, 'Kodeks cywilny');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (2, 'Kodeks karny');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (3, 'Kodeks postępowania cywilnego');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (4, 'Kodeks postępowania karnego');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (5, 'Kodeks pracy');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (6, 'Kodeks spółek handlowych');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (7, 'Kodeks rodzinny i opiekuńczy');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (8, 'Kodeks wykroczeń');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (9, 'Kodeks postępowania administracyjnego');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (10, 'Kodeks morski');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (11, 'Kodeks drogowy');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (12, 'Kodeks wyborczy');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (13, 'Kodeks finansowy');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (14, 'Kodeks etyki adwokackiej');
INSERT INTO Kodeks (id_kodeks, nazwa) VALUES (15, 'Kodeks urbanistyczny');


-- Table: Konstytucja
CREATE TABLE Konstytucja (
    id_artykul int  NOT NULL,
    numer_artykulu varchar(8)  NOT NULL,
    tresc varchar(512)  NOT NULL,
    rozdzial int  NOT NULL,
    uchwalenie date  NOT NULL,
    obowiazywanie date  NOT NULL,
    uchylenie date  NULL,
    CONSTRAINT Konstytucja_pk PRIMARY KEY (id_artykul)
) ;

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (1, '1', 'Rzeczpospolita Polska jest dobrem wspólnym wszystkich obywateli.', 1,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (2, '2', 'Rzeczpospolita Polska jest demokratycznym państwem prawnym urzeczywistniającym zasady sprawiedliwości społecznej.', 1,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (3, '3', 'Rzeczpospolita Polska przestrzega zasad suwerenności i niepodległości państwa oraz integralności jego terytorium.', 1,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (4, '4', 'Władza zwierzchnia w Rzeczypospolitej Polskiej należy do Narodu.', 1,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (5, '10', 'Ustrój Rzeczypospolitej Polskiej opiera się na podziale i równowadze władzy ustawodawczej, wykonawczej i sądowniczej.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (6, '11', 'Rzeczpospolita Polska zapewnia wolność tworzenia i działania partii politycznych.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (7, '30', 'Przyrodzona i niezbywalna godność człowieka stanowi źródło wolności i praw człowieka i obywatela.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (8, '31', 'Wolność człowieka podlega ochronie prawnej. Każdy jest obowiązany szanować wolności i prawa innych.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (9, '38', 'Rzeczpospolita Polska zapewnia każdemu człowiekowi prawną ochronę życia.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (10, '40', 'Zakazuje się stosowania tortur oraz okrutnego, nieludzkiego lub poniżającego traktowania i karania.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (11, '45', 'Każdy ma prawo do sprawiedliwego i jawnego rozpatrzenia sprawy przez niezależny i bezstronny sąd.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (12, '54', 'Każdemu zapewnia się wolność wyrażania swoich poglądów oraz pozyskiwania i rozpowszechniania informacji.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (13, '65', 'Każdemu zapewnia się wolność wyboru i wykonywania zawodu oraz wyboru miejsca pracy.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (14, '68', 'Każdy ma prawo do ochrony zdrowia. Obywatelom, niezależnie od ich sytuacji materialnej, władze publiczne zapewniają równy dostęp do świadczeń opieki zdrowotnej.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (15, '70', 'Każdy ma prawo do nauki. Nauka w szkołach publicznych jest bezpłatna.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (16, '74', 'Władze publiczne prowadzą politykę zapewniającą bezpieczeństwo ekologiczne współczesnym i przyszłym pokoleniom.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (17, '82', 'Obowiązkiem obywatela polskiego jest wierność Rzeczypospolitej Polskiej oraz troska o dobro wspólne.', 2,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (18, '104', 'Poseł przed rozpoczęciem wykonywania mandatu składa przed Sejmem ślubowanie o treści: Ślubuję uroczyście jako poseł na Sejm Rzeczypospolitej Polskiej rzetelnie i sumiennie wykonywać obowiązki wobec Narodu....', 3,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (19, '126', 'Prezydent Rzeczypospolitej Polskiej jest najwyższym przedstawicielem Rzeczypospolitej Polskiej i gwarantem ciągłości władzy państwowej.', 5,  '1997-04-02',  '1997-10-17', NULL);

INSERT INTO Konstytucja (id_artykul, numer_artykulu, tresc, rozdzial, uchwalenie, obowiazywanie, uchylenie)
VALUES (20, '187', 'Krajowa Rada Sądownictwa składa się z 25 członków.', 7,  '1997-04-02',  '1997-10-17', NULL);



-- Table: Panstwo
CREATE TABLE Panstwo (
    id_panstwo int  NOT NULL,
    nazwa varchar(32)  NOT NULL,
    ludnosc float(16)  NULL,
    powierzchnia float(16)  NULL,
    PKB float(16)  NULL,
    kontynent varchar(32)  NOT NULL,
    CONSTRAINT Panstwo_pk PRIMARY KEY (id_panstwo)
) ;

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (1, 'Polska', 38000000, 312696, 737.4, 'Europa');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (2, 'Niemcy', 83000000, 357022, 4211.6, 'Europa');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (3, 'Francja', 67000000, 551695, 3035.5, 'Europa');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (4, 'Włochy', 60000000, 301340, 2100.1, 'Europa');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (5, 'Hiszpania', 47000000, 505990, 1812.8, 'Europa');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (6, 'Stany Zjednoczone', 331000000, 9834000, 25000.0, 'Ameryka Północna');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (7, 'Chiny', 1410000000, 9597000, 17700.0, 'Azja');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (8, 'Rosja', 145000000, 17098242, 1770.0, 'Azja/Eurazja');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (9, 'Indie', 1400000000, 3287263, 3480.0, 'Azja');

INSERT INTO Panstwo (id_panstwo, nazwa, ludnosc, powierzchnia, PKB, kontynent)
VALUES (10, 'Japonia', 125000000, 377975, 5050.0, 'Azja');

-- Table: Panstwo_Umowa
CREATE TABLE Panstwo_Umowa (
    Panstwo_id_panstwo int  NOT NULL,
    Umowa_miedzynarodowa_id_umowa int  NOT NULL,
    CONSTRAINT Panstwo_Umowa_pk PRIMARY KEY (Panstwo_id_panstwo,Umowa_miedzynarodowa_id_umowa)
) ;

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (1, 1);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (1, 2);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (2, 1);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (2, 3);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (3, 3);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (3, 4);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (4, 2);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (4, 4);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (5, 5);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (6, 6);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (6, 7);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (7, 7);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (7, 8);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (8, 9);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (9, 10);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (10, 6);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (10, 8);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (1, 9);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (5, 10);

INSERT INTO Panstwo_Umowa (Panstwo_id_panstwo, Umowa_miedzynarodowa_id_umowa)
VALUES (8, 5);


-- Table: Partia
CREATE TABLE Partia (
    id_partia int  NOT NULL,
    nazwa varchar(64)  NOT NULL,
    CONSTRAINT Partia_pk PRIMARY KEY (id_partia)
) ;

INSERT INTO Partia (id_partia, nazwa) VALUES (1, 'Polska Partia Socjalistyczna');
INSERT INTO Partia (id_partia, nazwa) VALUES (2, 'Polskie Stronnictwo Ludowe');
INSERT INTO Partia (id_partia, nazwa) VALUES (3, 'Związek Ludowo-Narodowy');
INSERT INTO Partia (id_partia, nazwa) VALUES (4, 'Stronnictwo Narodowe');
INSERT INTO Partia (id_partia, nazwa) VALUES (5, 'Polska Zjednoczona Partia Robotnicza');
INSERT INTO Partia (id_partia, nazwa) VALUES (6, 'Solidarność Walcząca');
INSERT INTO Partia (id_partia, nazwa) VALUES (7, 'Platforma Obywatelska RP');
INSERT INTO Partia (id_partia, nazwa) VALUES (8, 'Prawo i Sprawiedliwość');
INSERT INTO Partia (id_partia, nazwa) VALUES (9, 'Unia Demokratyczna');
INSERT INTO Partia (id_partia, nazwa) VALUES (10, 'Sojusz Lewicy Demokratycznej');
INSERT INTO Partia (id_partia, nazwa) VALUES (11, 'Unia Pracy');
INSERT INTO Partia (id_partia, nazwa) VALUES (12, 'Konfederacja Wolność i Niepodległość');
INSERT INTO Partia (id_partia, nazwa) VALUES (13, 'Nowoczesna Ryszarda Petru');
INSERT INTO Partia (id_partia, nazwa) VALUES (14, 'Ruch Palikota');
INSERT INTO Partia (id_partia, nazwa) VALUES (15, 'Lewica');
INSERT INTO Partia (id_partia, nazwa) VALUES (16, 'Kukiz’15');


-- Table: Partia_Polityk
CREATE TABLE Partia_Polityk (
    Polityk_id_polityk int  NOT NULL,
    Partia_id_partia int  NOT NULL,
    wstapienie date  NOT NULL,
    opuszczenie date  NULL,
    CONSTRAINT Partia_Polityk_pk PRIMARY KEY (Polityk_id_polityk,Partia_id_partia,wstapienie)
) ;

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (1, 8, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (2, 8, '2005-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (3, 8, '2015-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (4, 8, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (5, 7, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (6, 7, '2005-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (7, 7, '2015-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (8, 7, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (9, 10, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (10, 10, '2005-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (11, 10, '2015-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (12, 10, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (13, 12, '2019-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (14, 7, '2001-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (14, 9, '1990-01-01', '2001-12-31');

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (15, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (15, 10, '1999-01-01', '2018-12-31');

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (16, 12, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (16, 16, '2015-01-01', '2019-12-31');

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (17, 11, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (18, 11, '2005-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (19, 11, '2015-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (20, 14, '2011-01-01', '2015-12-31');

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (21, 9, '1990-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (22, 8, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (23, 7, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (24, 10, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (25, 8, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (26, 7, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (27, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (28, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (28, 14, '2011-01-01', '2015-12-31');

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (29, 10, '2015-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (30, 11, '2015-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (31, 7, '2005-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (32, 10, '2005-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (33, 7, '2005-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (34, 7, '2005-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (35, 8, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (36, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (37, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (38, 10, '2015-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (39, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (40, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (40, 10, '2000-01-01', '2018-12-31');

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (41, 7, '2001-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (42, 8, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (43, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (44, 11, '2015-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (45, 7, '2001-10-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (46, 15, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (46, 14, '2005-01-01', '2010-12-31');

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (47, 12, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (48, 8, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (49, 12, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (49, 11, '2010-01-01', '2020-12-31');

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (50, 8, '2019-01-01', NULL);

INSERT INTO Partia_Polityk (Polityk_id_polityk, Partia_id_partia, wstapienie, opuszczenie)
VALUES (50, 16, '2015-01-01', '2018-12-31');



-- Table: Podmiot
CREATE TABLE Podmiot (
    id_podmiot int  NOT NULL,
    nazwa varchar(64)  NOT NULL,
    id_podmiot_grupujacy int  NULL,
    id_podmiot_kierowniczy int  NULL,
    CONSTRAINT Podmiot_pk PRIMARY KEY (id_podmiot)
) ;

INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (1, 'Sejm', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (2, 'Senat', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (3, 'Prezydent RP', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (4, 'Rząd RP', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (5, 'Obywatele RP', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (6, 'Premier RP', 4, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (7, 'Minister Finansów', 4, 6);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (8, 'Minister Zdrowia', 4, 6);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (9, 'Minister Edukacji', 4, 6);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (10, 'Minister Sprawiedliwości', 4, 6);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (11, 'Minister Obrony Narodowej', 4, 6);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (12, 'Poseł', 1, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (13, 'Senator', 2, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (14, 'Trybunał Konstytucyjny', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (15, 'Najwyższa Izba Kontroli', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (16, 'Rzecznik Praw Obywatelskich', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (17, 'Narodowy Bank Polski', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (18, 'Krajowa Rada Sądownictwa', NULL, NULL);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (19, 'Prokurator Generalny', NULL, 6);
INSERT INTO Podmiot (id_podmiot, nazwa, id_podmiot_grupujacy, id_podmiot_kierowniczy) VALUES (20, '100 tysięcy obywateli', NULL, NULL);

-- Table: Polityk
CREATE TABLE Polityk (
    id_polityk int  NOT NULL,
    imie varchar(64)  NOT NULL,
    nazwisko varchar(64)  NOT NULL,
    data_urodzenia date  NULL,
    miejsce_urodzenia varchar(64)  NULL,
    data_smierci date  NULL,
    CONSTRAINT Polityk_pk PRIMARY KEY (id_polityk)
) ;

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (1, 'Józef', 'Piłsudski', '1867-12-05', 'Zułów', '1935-05-12');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (2, 'Roman', 'Dmowski', '1864-08-09', 'Kamionek', '1939-01-02');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (3, 'Ignacy', 'Paderewski', '1860-11-06', 'Kuryłówka', '1941-06-29');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (4, 'Lech', 'Wałęsa', '1943-09-29', 'Popowo', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (5, 'Tadeusz', 'Mazowiecki', '1927-04-18', 'Płock', '2013-10-28');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (6, 'Aleksander', 'Kwaśniewski', '1954-11-15', 'Białogard', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (7, 'Andrzej', 'Duda', '1972-05-16', 'Kraków', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (8, 'Donald', 'Tusk', '1957-04-22', 'Gdańsk', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (9, 'Jarosław', 'Kaczyński', '1949-06-18', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (10, 'Zbigniew', 'Ziobro', '1970-08-18', 'Kraków', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (11, 'Mateusz', 'Morawiecki', '1968-06-20', 'Wrocław', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (12, 'Beata', 'Szydło', '1963-04-15', 'Oświęcim', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (13, 'Hanna', 'Suchocka', '1946-04-03', 'Pleszew', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (14, 'Ewa', 'Kopacz', '1956-12-03', 'Skaryszew', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (15, 'Kazimierz', 'Marcinkiewicz', '1959-12-20', 'Gorzów Wielkopolski', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (16, 'Władysław', 'Grabski', '1874-07-07', 'Borów', '1938-03-01');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (17, 'Jan', 'Olszewski', '1930-08-20', 'Warszawa', '2019-02-07');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (18, 'Michał', 'Kleiber', '1946-01-23', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (19, 'Grzegorz', 'Schetyna', '1963-02-18', 'Opole', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (20, 'Radosław', 'Sikorski', '1963-02-23', 'Bydgoszcz', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (21, 'Leszek', 'Miller', '1946-07-03', 'Żyrardów', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (22, 'Marek', 'Belka', '1952-01-09', 'Łódź', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (23, 'Włodzimierz', 'Cimoszewicz', '1950-09-13', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (24, 'Bogdan', 'Borusewicz', '1949-01-11', 'Rumia', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (25, 'Rafał', 'Trzaskowski', '1972-01-17', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (26, 'Katarzyna', 'Lubnauer', '1969-07-24', 'Łódź', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (27, 'Robert', 'Biedroń', '1976-04-13', 'Rymanów', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (28, 'Paweł', 'Kukiz', '1963-06-24', 'Paczków', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (29, 'Adrian', 'Zandberg', '1979-12-04', 'Hamburg', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (30, 'Mariusz', 'Błaszczak', '1969-09-19', 'Legionowo', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (31, 'Jerzy', 'Buzek', '1940-07-03', 'Śmiłowice', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (32, 'Bronisław', 'Komorowski', '1952-06-04', 'Oborniki Śląskie', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (33, 'Krzysztof', 'Bosak', '1982-06-13', 'Zielona Góra', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (34, 'Barbara', 'Nowacka', '1975-05-10', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (35, 'Joanna', 'Mucha', '1976-04-12', 'Płońsk', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (36, 'Tomasz', 'Grodzki', '1958-05-13', 'Szczecin', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (37, 'Elżbieta', 'Bieńkowska', '1964-02-04', 'Katowice', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (38, 'Ewa', 'Letowska', '1947-02-24', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (39, 'Adam', 'Bielan', '1974-09-12', 'Gdynia', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (40, 'Janusz', 'Korwin-Mikke', '1942-10-27', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (41, 'Jacek', 'Sasin', '1969-11-06', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (42, 'Michał', 'Dworczyk', '1975-07-22', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (43, 'Marian', 'Banaś', '1955-06-13', 'Piekielnik', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (44, 'Andrzej', 'Zieliński', '1978-10-21', 'Toruń', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (45, 'Monika', 'Jaruzelska', '1963-09-11', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (46, 'Maciej', 'Lasek', '1967-12-12', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (47, 'Grzegorz', 'Braun', '1967-03-11', 'Tarnów', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (48, 'Joanna', 'Scheuring-Wielgus', '1977-09-08', 'Toruń', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (49, 'Piotr', 'Gliński', '1954-04-20', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (50, 'Magdalena', 'Ogórek', '1979-02-23', 'Rybnik', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (51, 'Jan', 'Karski', '1914-04-24', 'Łódź', '2000-07-13');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (52, 'Władysław', 'Bartoszewski', '1922-02-19', 'Warszawa', '2015-04-24');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (53, 'Tadeusz', 'Kościuszko', '1746-02-04', 'Mereczowszczyzna', '1817-10-15');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (54, 'Adam', 'Mickiewicz', '1798-12-24', 'Zaosie', '1855-11-26');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (55, 'Stefan', 'Starzyński', '1893-08-19', 'Warszawa', '1943-12-21');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (56, 'Edward', 'Rydz-Śmigły', '1886-03-11', 'Brzeżany', '1941-12-02');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (57, 'Tomasz', 'Zalewski', '1971-05-15', 'Kraków', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (58, 'Maria', 'Konopnicka', '1842-05-23', 'Suwałki', '1910-10-08');

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (59, 'Antoni', 'Dudek', '1966-05-15', 'Kraków', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (60, 'Ryszard', 'Piotrowski', '1954-11-09', 'Warszawa', NULL);

INSERT INTO Polityk (id_polityk, imie, nazwisko, data_urodzenia, miejsce_urodzenia, data_smierci)
VALUES (61, 'Andrzej', 'Nowak', '1980-03-25', 'Warszawa', NULL);

-- Table: Polityk_Podmiot
CREATE TABLE Polityk_Podmiot (
    Polityk_id_polityk int  NOT NULL,
    Podmiot_id_podmiot int  NOT NULL,
    mianowanie date  NOT NULL,
    zwolnienie date  NULL,
    CONSTRAINT Polityk_Podmiot_pk PRIMARY KEY (Polityk_id_polityk,Podmiot_id_podmiot,mianowanie)
) ;

INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (6, 6,  '2007-11-16',  '2014-09-22');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (6, 12,  '2001-10-19',  '2014-09-22');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (6, 4,  '2011-11-18',  '2014-09-22');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (6, 11,  '1997-10-20',  '2014-09-22');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (1, 3,  '2015-08-06', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (2, 6,  '2019-11-15', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (3, 12,  '2005-10-19',  '2007-11-04');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (5, 12,  '2015-11-12', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (10, 8,  '2019-11-15', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (7, 7,  '2019-11-15', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (4, 6,  '1997-10-20',  '2015-11-12');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (8, 10,  '2019-11-15', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (11, 14,  '2007-11-15', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (9, 19,  '2020-08-12', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (12, 16,  '2016-09-09', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (13, 18,  '2017-01-25', NULL);
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (14, 5,  '2001-10-19',  '2005-10-18');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (15, 9,  '1990-12-22',  '1995-12-22');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (17, 2,  '1970-12-20',  '1980-08-31');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (18, 17,  '2015-11-12',  '2020-11-12');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (19, 6,  '1993-10-26',  '1997-10-17');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (19, 3,  '1995-12-23',  '2005-12-23');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (20, 12,  '2007-11-15',  '2015-11-15');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (20, 14,  '2010-08-06',  '2015-08-06');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (21, 7,  '2005-10-31',  '2007-11-16');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (21, 6,  '2005-10-31',  '2007-11-16');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (22, 4,  '1996-06-04',  '1997-10-20');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (22, 10,  '1997-10-21',  '2001-10-18');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (23, 18,  '2007-11-16',  '2011-11-18');
INSERT INTO Polityk_Podmiot (Polityk_id_polityk, Podmiot_id_podmiot, mianowanie, zwolnienie) VALUES (23, 19,  '2007-11-16',  '2011-11-18');

-- Table: Rozporzadzenie
CREATE TABLE Rozporzadzenie (
    id_rozporzadzenie int  NOT NULL,
    opis varchar(512)  NOT NULL,
    numer_w_Dzienniku_Ustaw varchar(32)  NOT NULL,
    uchwalenie date  NOT NULL,
    obowiazywanie date  NOT NULL,
    uchylenie date NULL,
    Podmiot_id_podmiot int  NOT NULL,
    CONSTRAINT Rozporzadzenie_pk PRIMARY KEY (id_rozporzadzenie)
) ;

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (1, 'Rozporządzenie Ministra Zdrowia z dnia 19 grudnia 2024 r. zmieniające rozporządzenie w sprawie świadczeń gwarantowanych z zakresu leczenia stomatologicznego', 'D2025000000101',  '2024-12-19',  '2025-01-02', NULL, 10);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (2, 'Rozporządzenie Ministra Sprawiedliwości z dnia 31 grudnia 2024 r. zmieniające rozporządzenie – Regulamin urzędowania sądów powszechnych', 'D2025000000201',  '2024-12-31',  '2025-01-02', NULL, 11);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (3, 'Obwieszczenie Prezesa Rady Ministrów z dnia 31 grudnia 2024 r. w sprawie ogłoszenia jednolitego tekstu rozporządzenia Rady Ministrów w sprawie utworzenia, organizacji i trybu działania Komisji Kodyfikacyjnej Prawa Karnego', 'D2025000000301',  '2024-12-31',  '2025-01-02', NULL, 6);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (4, 'Obwieszczenie Ministra Sprawiedliwości z dnia 4 grudnia 2024 r. w sprawie ogłoszenia jednolitego tekstu rozporządzenia Ministra Sprawiedliwości w sprawie wykazu zakładów leczniczych, w tym psychiatrycznych, przeznaczonych do wykonywania tymczasowego aresztowania oraz warunków zabezpieczenia tych zakładów', 'D2025000000401',  '2024-12-04',  '2025-01-03', NULL, 11);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (5, 'Rozporządzenie Rady Ministrów z dnia 24 grudnia 2024 r. zmieniające rozporządzenie w sprawie szczegółowego sposobu prowadzenia gospodarki finansowej Państwowego Gospodarstwa Wodnego Wody Polskie', 'D2024000197001',  '2024-12-24',  '2024-12-31', NULL, 6);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (6, 'Rozporządzenie Ministra Zdrowia z dnia 30 grudnia 2024 r. zmieniające rozporządzenie w sprawie świadczeń gwarantowanych z zakresu ambulatoryjnej opieki specjalistycznej', 'D2024000197701',  '2024-12-30',  '2024-12-31', NULL, 10);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (7, 'Rozporządzenie Ministra Sprawiedliwości z dnia 31 grudnia 2024 r. zmieniające rozporządzenie – Regulamin urzędowania sądów powszechnych', 'D2024000197201',  '2024-12-31',  '2024-12-31', NULL, 11);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (8, 'Rozporządzenie Ministra Obrony Narodowej z dnia 2 stycznia 2025 r. w sprawie określenia limitu zezwoleń na utworzenie oddziałów przygotowania wojskowego w roku 2025', 'D2025000001701',  '2025-01-02',  '2025-01-08', NULL, 12);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (9, 'Rozporządzenie Ministra Finansów z dnia 22 grudnia 2024 r. w sprawie oznaczania wyrobów akcyzowych znakami akcyzy', 'D2024000197301',  '2024-12-22',  '2024-12-31', NULL, 9);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (10, 'Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 27 grudnia 2024 r. w sprawie wysokości i warunków przyznawania policjantom równoważnika pieniężnego w zamian za umundurowanie', 'D2024000196301',  '2024-12-27',  '2024-12-30', NULL, 8);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (11, 'Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 22 grudnia 2024 r. zmieniające rozporządzenie w sprawie wykazu punktów wjazdu podróżnych oraz warunków i sposobu współpracy organów Inspekcji Weterynaryjnej z organami celnymi przy kontroli przemieszczanych w celach niehandlowych zwierząt domowych towarzyszących podróżnym', 'D2024000198101',  '2024-12-22',  '2024-12-31', NULL, 13);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (12, 'Rozporządzenie Ministra Przemysłu z dnia 24 grudnia 2024 r. zmieniające rozporządzenie w sprawie metod badania jakości paliw ciekłych', 'D2024000196601',  '2024-12-24',  '2024-12-30', NULL, 14);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (13, 'Rozporządzenie Ministra Klimatu i Środowiska z dnia 24 grudnia 2024 r. zmieniające rozporządzenie w sprawie stawek opłat produktowych dla poszczególnych rodzajów opakowań', 'D2024000196001',  '2024-12-24',  '2024-12-30', NULL, 15);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (14, 'Rozporządzenie Ministra Zdrowia z dnia 24 grudnia 2024 r. zmieniające rozporządzenie w sprawie zakresu informacji gromadzonych w Systemie Ewidencji Zasobów Ochrony Zdrowia oraz sposobu i terminów przekazywania tych informacji', 'D2024000195201',  '2024-12-24',  '2024-12-30', NULL, 10);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (15, 'Rozporządzenie Prezesa Rady Ministrów z dnia 3 stycznia 2025 r. w sprawie wyborów do rady gminy Grabówka oraz wyborów wójta gminy Grabówka w województwie podlaskim', 'D2025000001001',  '2025-01-03',  '2025-01-03', NULL, 6);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (16, 'Rozporządzenie Ministra Cyfryzacji z dnia 3 stycznia 2025 r. zmieniające rozporządzenie w sprawie zakresu danych udostępnianych w postaci elektronicznej z centralnej ewidencji pojazdów', 'D2025000001301',  '2025-01-03',  '2025-01-07', NULL, 7);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (17, 'Rozporządzenie Ministra Obrony Narodowej z dnia 2 stycznia 2025 r. zmieniające rozporządzenie w sprawie postępowania w zakresie zaopatrzenia emerytalnego funkcjonariuszy Służby Kontrwywiadu Wojskowego i Służby Wywiadu Wojskowego oraz ich rodzin', 'D2025000001401',  '2025-01-02',  '2025-01-07', NULL, 12);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (18, 'Rozporządzenie Ministra Infrastruktury z dnia 7 stycznia 2025 r. zmieniające rozporządzenie w sprawie egzaminów kwalifikacyjnych oraz wynagradzania członków zespołu egzaminacyjnego i obsługi administracyjnej egzaminu', 'D2025000003201',  '2025-01-07',  '2025-01-10', NULL, 13);

INSERT INTO Rozporzadzenie (id_rozporzadzenie, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Podmiot_id_podmiot)
VALUES (19, 'Rozporządzenie Ministra Zdrowia z dnia 3 stycznia 2025 r. w sprawie określenia wzoru dokumentu Karta stażu podyplomowego lekarza oraz wzoru dokumentu Karta stażu podyplomowego lekarza dentysty', 'D2025000002501',  '2025-01-03',  '2025-01-09', NULL, 10);


-- Table: Umowa_miedzynarodowa
CREATE TABLE Umowa_miedzynarodowa (
    id_umowa int  NOT NULL,
    uchwalenie date  NOT NULL,
    obowiazywanie date  NOT NULL,
    uchylenie date  NULL,
    organizacja_miedzynarodowa varchar(128)  NULL,
    CONSTRAINT Umowa_miedzynarodowa_pk PRIMARY KEY (id_umowa)
) ;

INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (1,  '2018-07-17',  '2019-01-01', NULL, 'Unia Europejska - Japonia');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (2,  '2023-09-20',  '2024-01-01', NULL, 'Środkowoeuropejski Program Wymiany Uniwersyteckiej (CEEPUS IV)');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (3,  '1976-09-20',  '1978-01-01',  '2024-12-31', 'Międzynarodowa Organizacja Łączności Kosmicznej Intersputnik');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (4,  '1996-11-30',  '1998-01-01',  '2024-12-31', 'Międzynarodowy System i Organizacja Łączności Kosmicznej Intersputnik');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (5,  '1977-05-27',  '1978-01-01',  '2025-01-08', 'Porozumienie o unikaniu podwójnego opodatkowania z Węgrami');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (6,  '1978-05-19',  '1979-01-01',  '2025-01-08', 'Porozumienie o unikaniu podwójnego opodatkowania z Mongolią');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (7,  '2005-12-15',  '2006-01-01', NULL, 'Międzynarodowy Pakt Praw Obywatelskich i Politycznych');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (8,  '2003-03-15',  '2004-01-01', NULL, 'Europejska Konwencja o Ochronie Praw Człowieka i Podstawowych Wolności');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (9,  '2020-05-01',  '2021-01-01', NULL, 'Porozumienie o wolnym handlu między Unią Europejską a Kanadą (CETA)');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (10,  '2015-10-05',  '2016-01-01', NULL, 'Transpacyficzne Partnerstwo Handlowe (TPP)');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (11,  '1998-07-17',  '2002-07-01', NULL, 'Statut Rzymski Międzynarodowego Trybunału Karnego');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (12,  '2000-12-13',  '2003-01-01', NULL, 'Karta Praw Podstawowych Unii Europejskiej');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (13,  '1995-12-14',  '1996-12-14', NULL, 'Traktat z Schengen');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (14,  '2014-06-27',  '2015-01-01', NULL, 'Porozumienie Stowarzyszeniowe UE - Ukraina');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (15,  '2011-12-08',  '2012-06-01', NULL, 'Europejska Strategia Bezpieczeństwa i Obrony');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (16,  '1992-05-05',  '1993-01-01', NULL, 'Traktat o Unii Europejskiej z Maastricht');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (17,  '1957-03-25',  '1958-01-01', NULL, 'Traktaty Rzymskie');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (18,  '1945-06-26',  '1945-10-24', NULL, 'Karta Narodów Zjednoczonych');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (19,  '1966-12-16',  '1976-01-03', NULL, 'Międzynarodowy Pakt Gospodarczy, Społeczny i Kulturalny');
INSERT INTO Umowa_miedzynarodowa (id_umowa, uchwalenie, obowiazywanie, uchylenie, organizacja_miedzynarodowa) VALUES (20,  '1982-12-10',  '1994-11-16', NULL, 'Konwencja Narodów Zjednoczonych o prawie morza');

-- Table: Ustawa
CREATE TABLE Ustawa (
    id_ustawa int  NOT NULL,
    opis varchar(512)  NULL,
    numer_w_Dzienniku_Ustaw varchar(32)  NOT NULL,
    uchwalenie date  NOT NULL,
    obowiazywanie date  NOT NULL,
    uchylenie date  NULL,
    Prezydent varchar(32)  NOT NULL,
    Podmiot_id_podmiot int  NOT NULL,
    CONSTRAINT Ustawa_pk PRIMARY KEY (id_ustawa)
) ;

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (1, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy – Prawo lotnicze', 'D2025000003101',  '2024-12-05',  '2025-01-10', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (2, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o sporcie', 'D2025000002801',  '2024-12-05',  '2025-01-09', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (3, 'Ustawa z dnia 6 grudnia 2024 r. o zmianie ustawy o dniach wolnych od pracy oraz niektórych innych ustaw', 'D2024000196501',  '2024-12-06',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (4, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o Funduszu Ochrony Rolnictwa oraz niektórych innych ustaw', 'D2024000196401',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (5, 'Ustawa z dnia 15 grudnia 2016 r. o zmianie ustawy o rachunkowości', 'D2017000000501',  '2016-12-15',  '2017-01-11', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (6, 'Ustawa z dnia 15 grudnia 2016 r. o zmianie ustawy o podatku dochodowym od osób fizycznych', 'D2017000000601',  '2016-12-15',  '2017-01-11', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (7, 'Ustawa z dnia 15 grudnia 2016 r. o zmianie ustawy o podatku dochodowym od osób prawnych', 'D2017000000701',  '2016-12-15',  '2017-01-11', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (8, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o rehabilitacji zawodowej i społecznej oraz zatrudnianiu osób niepełnosprawnych', 'D2024000196101',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (9, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy – Prawo o ruchu drogowym', 'D2024000197201',  '2024-12-05',  '2024-12-31', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (10, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy – Prawo wodne', 'D2024000197001',  '2024-12-05',  '2024-12-31', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (11, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o podatkach lokalnych', 'D2024000196901',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (12, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o ubezpieczeniach społecznych', 'D2024000196801',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (13, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o pomocy społecznej', 'D2024000196701',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (14, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o ochronie środowiska', 'D2024000196601',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (15, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o ewidencji gruntów', 'D2024000195401',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (16, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o Policji', 'D2024000195301',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (17, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o Żandarmerii Wojskowej', 'D2025000001201',  '2024-12-05',  '2025-01-07', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (18, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o Służbie Ochrony Państwa', 'D2025000003401',  '2024-12-05',  '2025-01-10', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (19, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o Żegludze Śródlądowej', 'D2025000001801',  '2024-12-05',  '2025-01-08', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (20, 'Ustawa z dnia 5 grudnia 2024 r. o zmianie ustawy o sporcie i rekreacji', 'D2024000196401',  '2024-12-05',  '2024-12-30', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (21, 'Ustawa z dnia 12 lutego 2016 r. o zmianie ustawy o Kodeksie cywilnym', 'D201600000121',  '2016-02-12',  '2016-03-01', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (22, 'Ustawa z dnia 15 maja 2014 r. o zmianie ustawy o samorządzie terytorialnym', 'D2014000001501',  '2014-05-15',  '2014-06-01', NULL, 'Bronisław Komorowski', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (23, 'Ustawa z dnia 30 czerwca 1998 r. – Przepisy wprowadzające ustawy reformujące administrację publiczną', 'D199800000301',  '1998-06-30',  '1999-01-01', NULL, 'Aleksander Kwaśniewski', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (24, 'Ustawa z dnia 20 listopada 2002 r. o zmianie ustawy – Prawo oświatowe', 'D200200000201',  '2002-11-20',  '2003-01-01', NULL, 'Aleksander Kwaśniewski', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (25, 'Ustawa z dnia 5 stycznia 1991 r. o Kodeksie wyborczym', 'D199100000501',  '1991-01-05',  '1991-03-01', NULL, 'Lech Wałęsa', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (26, 'Ustawa z dnia 18 grudnia 2015 r. – Prawo ochrony środowiska', 'D201500000181',  '2015-12-18',  '2016-01-01', NULL, 'Andrzej Duda', 3);

INSERT INTO Ustawa (id_ustawa, opis, numer_w_Dzienniku_Ustaw, uchwalenie, obowiazywanie, uchylenie, Prezydent, Podmiot_id_podmiot)
VALUES (27, 'Ustawa z dnia 7 lipca 2005 r. o zmianie ustawy o dochodach jednostek samorządu terytorialnego', 'D200500000701',  '2005-07-07',  '2006-01-01', NULL, 'Aleksander Kwaśniewski', 3);

-- Table: Ustawa_Rozporzadzenie
CREATE TABLE Ustawa_Rozporzadzenie (
    Rozporzadzenie_id_rozporzadzenie int  NOT NULL,
    Ustawa_id_ustawa int  NOT NULL,
    CONSTRAINT Ustawa_Rozporzadzenie_pk PRIMARY KEY (Rozporzadzenie_id_rozporzadzenie,Ustawa_id_ustawa)
) ;

INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (1, 10);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (2, 16);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (3, 23);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (4, 14);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (5, 9);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (6, 12);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (7, 17);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (8, 11);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (9, 13);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (10, 3);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (11, 4);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (12, 15);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (13, 18);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (14, 20);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (15, 25);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (16, 1);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (17, 2);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (18, 19);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (19, 7);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (6, 10);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (14, 10);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (7, 1);
INSERT INTO Ustawa_Rozporzadzenie (Rozporzadzenie_id_rozporzadzenie, Ustawa_id_ustawa) VALUES (7, 3);


-- Table: Ustawa_Kodeks
CREATE TABLE Ustawa_Kodeks (
    Kodeks_id_kodeks int  NOT NULL,
    Ustawa_id_ustawa int  NOT NULL,
    wprowadzenie_zmiany date  NOT NULL,
    aktualny_tekst_jednolity varchar(64)  NOT NULL,
    CONSTRAINT Ustawa_Kodeks_pk PRIMARY KEY (Ustawa_id_ustawa,Kodeks_id_kodeks)
) ;

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (1, 21,  '2016-02-12', 'D201600000121');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (2, 22,  '2014-05-15', 'D2014000001501');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (3, 23,  '1998-06-30', 'D199800000301');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (4, 24,  '2002-11-20', 'D200200000201');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (1, 25,  '1991-01-05', 'D199100000501');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (5, 26,  '2015-12-18', 'D201500000181');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (6, 27,  '2005-07-07', 'D200500000701');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (3, 8,  '2024-12-05', 'D2024000196101');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (2, 9,  '2024-12-05', 'D2024000197201');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (10, 10,  '2024-12-05', 'D2024000197001');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (11, 15,  '2024-12-05', 'D2024000195401');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (12, 13,  '2024-12-05', 'D2024000196701');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (4, 16,  '2024-12-05', 'D2024000195301');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (8, 17,  '2024-12-05', 'D2025000001201');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (5, 18,  '2024-12-05', 'D2025000003401');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (7, 19,  '2024-12-05', 'D2025000001801');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (5, 20,  '2024-12-05', 'D2024000196401');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (2, 3,  '2024-12-06', 'D2024000196501');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (14, 7,  '2024-12-05', 'D2024000197401');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (1, 6,  '2024-12-05', 'D2024000197501');

INSERT INTO Ustawa_Kodeks (Kodeks_id_kodeks, Ustawa_id_ustawa, wprowadzenie_zmiany, aktualny_tekst_jednolity)
VALUES (2, 5,  '2024-12-05', 'D2024000197601');

-- Table: Ustawa_nadrzedna
CREATE TABLE Ustawa_nadrzedna (
    Ustawa_id_ustawa int  NOT NULL,
    Ustawa_id_ustawa_nadrzedna int  NOT NULL,
    CONSTRAINT Ustawa_nadrzedna_pk PRIMARY KEY (Ustawa_id_ustawa_nadrzedna,Ustawa_id_ustawa)
) ;

INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (4, 1);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (8, 4);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (11, 8);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (3, 2);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (5, 3);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (9, 7);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (14, 9);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (17, 14);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (20, 19);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (23, 22);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (25, 24);
INSERT INTO Ustawa_nadrzedna (Ustawa_id_ustawa, Ustawa_id_ustawa_nadrzedna) VALUES (27, 26);

-- Table: Konstytucja_Ustawa_Umowa
CREATE TABLE Konstytucja_Ustawa_Umowa (
    id int  NOT NULL,
    Konstytucja_id_artykul int  NULL,
    Ustawa_id_ustawa int  NULL,
    Umowa_miedzynarodowa_id_umowa int  NULL,
    CONSTRAINT Konstytucja_Ustawa_Umowa_pk PRIMARY KEY (id)
) ;


INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (1, 1, 1, NULL);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (2, 2, 2, 1);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (3, 3, 3, NULL);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (4, 4, NULL, 2);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (5, 5, 4, NULL);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (6, 6, 5, 3);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (7, 7, NULL, 4);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (8, 8, 6, 5);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (9, 9, NULL, 6);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (10, 10, 7, NULL);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (11, 11, 8, 7);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (12, 12, 9, NULL);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (13, 13, 10, 8);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (14, 14, NULL, 9);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (15, 15, 11, NULL);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (16, 16, 12, 10);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (17, 17, NULL, 11);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (18, 18, 13, 12);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (19, 19, NULL, 13);

INSERT INTO Konstytucja_Ustawa_Umowa (id, Konstytucja_id_artykul, Ustawa_id_ustawa, Umowa_miedzynarodowa_id_umowa)
VALUES (20, 20, 14, NULL);


-- foreign keys
-- Reference: Podmiot_Podmiot (table: Podmiot)
ALTER TABLE Podmiot ADD CONSTRAINT Podmiot_Podmiot
    FOREIGN KEY (id_podmiot_kierowniczy)
    REFERENCES Podmiot (id_podmiot);

-- Reference: Podmiot_Podmiot1 (table: Podmiot)
ALTER TABLE Podmiot ADD CONSTRAINT Podmiot_Podmiot1
    FOREIGN KEY (id_podmiot_grupujacy)
    REFERENCES Podmiot (id_podmiot);

-- Reference: Rozporzadzenie_Podmiot (table: Rozporzadzenie)
ALTER TABLE Rozporzadzenie ADD CONSTRAINT Rozporzadzenie_Podmiot
    FOREIGN KEY (Podmiot_id_podmiot)
    REFERENCES Podmiot (id_podmiot);

-- Reference: Table_13_Rozporzadzenie (table: Ustawa_Rozporzadzenie)
ALTER TABLE Ustawa_Rozporzadzenie ADD CONSTRAINT Table_13_Rozporzadzenie
    FOREIGN KEY (Rozporzadzenie_id_rozporzadzenie)
    REFERENCES Rozporzadzenie (id_rozporzadzenie);

-- Reference: Table_13_Ustawa (table: Ustawa_Rozporzadzenie)
ALTER TABLE Ustawa_Rozporzadzenie ADD CONSTRAINT Table_13_Ustawa
    FOREIGN KEY (Ustawa_id_ustawa)
    REFERENCES Ustawa (id_ustawa);

-- Reference: Table_15_Podmiot (table: Polityk_Podmiot)
ALTER TABLE Polityk_Podmiot ADD CONSTRAINT Table_15_Podmiot
    FOREIGN KEY (Podmiot_id_podmiot)
    REFERENCES Podmiot (id_podmiot);

-- Reference: Table_15_Polityk (table: Polityk_Podmiot)
ALTER TABLE Polityk_Podmiot ADD CONSTRAINT Table_15_Polityk
    FOREIGN KEY (Polityk_id_polityk)
    REFERENCES Polityk (id_polityk);

-- Reference: Table_16_Partia (table: Partia_Polityk)
ALTER TABLE Partia_Polityk ADD CONSTRAINT Table_16_Partia
    FOREIGN KEY (Partia_id_partia)
    REFERENCES Partia (id_partia);

-- Reference: Table_16_Polityk (table: Partia_Polityk)
ALTER TABLE Partia_Polityk ADD CONSTRAINT Table_16_Polityk
    FOREIGN KEY (Polityk_id_polityk)
    REFERENCES Polityk (id_polityk);

-- Reference: Table_3_Ustawa (table: Ustawa_nadrzedna)
ALTER TABLE Ustawa_nadrzedna ADD CONSTRAINT Table_3_Ustawa
    FOREIGN KEY (Ustawa_id_ustawa)
    REFERENCES Ustawa (id_ustawa);
    
    -- Reference: Table_3a_Ustawa (table: Ustawa_nadrzedna)
ALTER TABLE Ustawa_nadrzedna ADD CONSTRAINT Table_3a_Ustawa
    FOREIGN KEY (Ustawa_id_ustawa_nadrzedna)
    REFERENCES Ustawa (id_ustawa);
    
-- Reference: Table_5_Konstytucja (table: Konstytucja_Ustawa_Umowa)
ALTER TABLE Konstytucja_Ustawa_Umowa ADD CONSTRAINT Table_5_Konstytucja
    FOREIGN KEY (Konstytucja_id_artykul)
    REFERENCES Konstytucja (id_artykul);

-- Reference: Table_5_Umowa_miedzynarodowa (table: Konstytucja_Ustawa_Umowa)
ALTER TABLE Konstytucja_Ustawa_Umowa ADD CONSTRAINT Table_5_Umowa_miedzynarodowa
    FOREIGN KEY (Umowa_miedzynarodowa_id_umowa)
    REFERENCES Umowa_miedzynarodowa (id_umowa);

-- Reference: Table_5_Ustawa (table: Konstytucja_Ustawa_Umowa)
ALTER TABLE Konstytucja_Ustawa_Umowa ADD CONSTRAINT Table_5_Ustawa
    FOREIGN KEY (Ustawa_id_ustawa)
    REFERENCES Ustawa (id_ustawa);

-- Reference: Table_7_Panstwo (table: Panstwo_Umowa)
ALTER TABLE Panstwo_Umowa ADD CONSTRAINT Table_7_Panstwo
    FOREIGN KEY (Panstwo_id_panstwo)
    REFERENCES Panstwo (id_panstwo);

-- Reference: Table_7_Umowa_miedzynarodowa (table: Panstwo_Umowa)
ALTER TABLE Panstwo_Umowa ADD CONSTRAINT Table_7_Umowa_miedzynarodowa
    FOREIGN KEY (Umowa_miedzynarodowa_id_umowa)
    REFERENCES Umowa_miedzynarodowa (id_umowa);

-- Reference: Table_9_Kodeks (table: Ustawa_Kodeks)
ALTER TABLE Ustawa_Kodeks ADD CONSTRAINT Table_9_Kodeks
    FOREIGN KEY (Kodeks_id_kodeks)
    REFERENCES Kodeks (id_kodeks);

-- Reference: Table_9_Ustawa (table: Ustawa_Kodeks)
ALTER TABLE Ustawa_Kodeks ADD CONSTRAINT Table_9_Ustawa
    FOREIGN KEY (Ustawa_id_ustawa)
    REFERENCES Ustawa (id_ustawa);

-- Reference: Ustawa_Podmiot (table: Ustawa)
ALTER TABLE Ustawa ADD CONSTRAINT Ustawa_Podmiot
    FOREIGN KEY (Podmiot_id_podmiot)
    REFERENCES Podmiot (id_podmiot);
