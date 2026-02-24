USE CashOrderDB;
GO

SET IDENTITY_INSERT dbo.Type_subvision ON;
INSERT INTO dbo.Type_subvision (id, Name, Code) VALUES
(1, N'Отделение', N'BR');
SET IDENTITY_INSERT dbo.Type_subvision OFF;

SET IDENTITY_INSERT dbo.Type_of_document ON;
INSERT INTO dbo.Type_of_document (id, Name, [Country-code]) VALUES
(1, N'Паспорт РФ', N'RU');
SET IDENTITY_INSERT dbo.Type_of_document OFF;

SET IDENTITY_INSERT dbo.Subvision ON;
INSERT INTO dbo.Subvision
(id, Code_sobvision, Name, Type_subvision, City, [Address], Open_time, Close_time, Phone, Active)
VALUES
(1, N'BR-001', N'Отделение Павелецкая', 1, N'Москва', N'Тверская 156', '09:00', '18:00', N'89170000001', 1),
(2, N'BR-002', N'Отделение Тверская', 1, N'Москва', N'Ленинградский 101', '09:00', '18:00', N'89170000002', 1),
(3, N'BR-003', N'Отделение Таганская', 1, N'Москва', N'Варшавское 502', '09:00', '18:00', N'89170000003', 1);
SET IDENTITY_INSERT dbo.Subvision OFF;

SET IDENTITY_INSERT dbo.Employees ON;
INSERT INTO dbo.Employees
(id, Subdivision_id, Surname, Name, MiddleName, Position, Phone, Email, Hiring_date, Active, created_at)
VALUES
(1,1,N'Хабибуллин',N'Альмир',N'Фларитович',N'Менеджер',N'89170000011',N'alm@bank.ru','2022-01-01',1,'2022-01-01'),
(2,1,N'Капибарова',N'Капибара',N'Капибаровна',N'Оператор',N'89170000012',N'kapib@bank.ru','2023-02-01',1,'2023-02-01'),
(3,2,N'Солнцев',N'Максим',N'Солнцевич',N'Менеджер',N'89170000013',N'soln@bank.ru','2021-03-01',1,'2024-03-01'),
(4,2,N'Ноутбукова',N'Ольга',N'Викторовна',N'Оператор',N'89170000014',N'laptop@bank.ru','2024-01-10',1,'2024-01-10'),
(5,3,N'Меньшиков',N'Дмитрий',N'Павлович',N'Менеджер',N'89170000015',N'menshikov@bank.ru','2020-05-05',1,'2025-05-05'),
(6,3,N'Алиева',N'Регина',N'Рустамовна',N'Оператор',N'89170000016',N'aliev@bank.ru','2023-06-06',1,'2023-06-06');
SET IDENTITY_INSERT dbo.Employees OFF;

SET IDENTITY_INSERT dbo.Client ON;
INSERT INTO dbo.Client
(id, Surname, Name, MiddleName, DoB, [Address], Phone, Email)
VALUES
(1,N'Опачкин',N'Алексей',N'Опачкинович','1990-05-10',N'Москва',N'99000000001',N'opa@mail.ru'),
(2,N'Ибрагимова',N'Софья',N'Инновна','1995-07-12',N'Москва',N'89000000002',N'ibragim@mail.ru'),
(3,N'Булатов',N'Булат',N'Булатович','1988-03-01',N'Москва',N'89000000003',N'bulat@mail.ru'),
(4,N'Орлов',N'Орел',N'Орелович','1999-11-21',N'Москва',N'89000000004',N'orlov@mail.ru'),
(5,N'Павлов',N'павел',N'Павлович','1993-09-09',N'Москва',N'89000000005',N'pavlov@mail.ru'),
(6,N'Янмурзина',N'Елена',N'Елиновна','1997-04-14',N'Москва',N'89000000006',N'elena@mail.ru'),
(7,N'Сидоров',N'Сидор',N'Сидорович','1985-12-12',N'Москва',N'89000000007',N'sid@mail.ru'),
(8,N'Жаренкова',N'Софья',N'Владимировна','1998-08-08',N'Москва',N'89000000008',N'zharenk@mail.ru');
SET IDENTITY_INSERT dbo.Client OFF;

EXEC sp_rename 'dbo.Client_account.[Opening-date]', 'Opening_date', 'COLUMN';

SET IDENTITY_INSERT dbo.Client_account ON;

INSERT INTO dbo.Client_account
(id, Client_id, Number, Type, Valuta, Status, Opening_date, Created_at)
VALUES
(1,1,408178100000000001,N'DEBIT','RUB',N'ACTIVE','2021-01-10','2021-01-10T10:00:00'),
(2,2,408178100000000002,N'DEBIT','RUB',N'ACTIVE','2020-02-20','2020-02-20T10:00:00'),
(3,3,408178100000000003,N'DEBIT','RUB',N'ACTIVE','2022-06-05','2022-06-05T10:00:00'),
(4,4,408178100000000004,N'DEBIT','RUB',N'ACTIVE','2019-09-01','2019-09-01T10:00:00'),
(5,5,408178100000000005,N'DEBIT','RUB',N'ACTIVE','2018-03-18','2018-03-18T10:00:00'),
(6,6,408178100000000006,N'DEBIT','RUB',N'ACTIVE','2023-04-11','2023-04-11T10:00:00'),
(7,7,408178100000000007,N'DEBIT','RUB',N'ACTIVE','2024-08-30','2024-08-30T10:00:00'),
(8,8,408178100000000008,N'DEBIT','RUB',N'ACTIVE','2017-12-12','2017-12-12T10:00:00');

SET IDENTITY_INSERT dbo.Client_account OFF;



SET IDENTITY_INSERT dbo.Client_documents ON;

INSERT INTO dbo.Client_documents
(id, Client_id, Type_of_document_id, Number, Series, Issued_by, Issue_date, Validity_period, Active, Created_at)
VALUES
(1,1,1,N'1234',N'4501',N'ОВД Тверской','2016-05-01','2026-05-01',1,'2026-01-10T10:00:00'),
(2,2,1,N'2341',N'4502',N'ОВД Арбат','2014-03-12','2024-03-12',0,'2026-01-10T10:00:00'),
(3,3,1,N'3451',N'4503',N'ОВД Пресненский','2020-09-09','2030-09-09',1,'2026-01-10T10:00:00'),
(4,4,1,N'4561',N'4504',N'ОВД Мещанский','2018-01-20','2028-01-20',1,'2026-01-10T10:00:00'),
(5,5,1,N'5671',N'4505',N'ОВД Таганский','2017-07-07','2027-07-07',1,'2026-01-10T10:00:00'),
(6,6,1,N'6781',N'4506',N'ОВД Басманный','2019-10-10','2029-10-10',1,'2026-01-10T10:00:00'),
(7,7,1,N'7891',N'4507',N'ОВД Хорошёвский','2015-02-02','2025-02-02',0,'2026-01-10T10:00:00'),
(8,8,1,N'8901',N'4508',N'ОВД Черёмушки','2013-12-12','2023-12-12',0,'2026-01-10T10:00:00');

SET IDENTITY_INSERT dbo.Client_documents OFF;

SET IDENTITY_INSERT dbo.Cash_order ON;

INSERT INTO dbo.Cash_order
(id, Number_of_order, Client_id, Subvision_id, Amount, Valuta, Issue_code, Expires_at, Comment, Created_at, Employess_id, Client_account_id)
VALUES
-- Branch 1 (6)
(1, N'ORD-0001', 1, 1, 15000000.00, 'RUB', N'834921', '2025-09-03T18:00:00', N'Покапка дома', '2025-09-01T10:15:00', NULL, 1),
(2, N'ORD-0002', 2, 1, 50000.00, 'RUB', N'120045', '2025-10-12T18:00:00', NULL,         '2025-10-10T11:30:00', 2,    2),
(3, N'ORD-0003', 3, 1, 20000.00, 'RUB', N'998877', '2025-11-05T18:00:00', N'Путешествие','2025-11-03T09:40:00', NULL, 3),
(4, N'ORD-0004', 4, 1, 10000.00, 'RUB', N'554433', '2025-12-22T18:00:00', NULL,         '2025-12-20T16:05:00', 1,    4),
(5, N'ORD-0005', 5, 1, 75000.00, 'RUB', N'662211', '2026-01-18T18:00:00', N'Техника',   '2026-01-16T13:25:00', NULL, 5),
(6, N'ORD-0006', 6, 1, 30000.00, 'RUB', N'313131', '2026-02-10T18:00:00', NULL,         '2026-02-08T10:10:00', 2,    6),

-- Branch 2 (6)
(7, N'ORD-0007', 7, 2, 12000.00, 'RUB', N'121212', '2025-08-18T18:00:00', NULL,         '2025-08-16T12:00:00', NULL, 7),
(8, N'ORD-0008', 8, 2, 42000.00, 'RUB', N'343434', '2025-09-28T18:00:00', N'Ремонт',    '2025-09-26T15:30:00', 3,    8),
(9, N'ORD-0009', 1, 2, 18000.00, 'RUB', N'565656', '2025-10-08T18:00:00', NULL,         '2025-10-06T09:20:00', 4,    1),
(10,N'ORD-0010', 2, 2, 65000.00, 'RUB', N'787878', '2025-11-18T18:00:00', N'Подарок',   '2025-11-16T17:10:00', NULL, 2),
(11,N'ORD-0011', 3, 2, 22000.00, 'RUB', N'909090', '2025-12-03T18:00:00', NULL,         '2025-12-01T10:55:00', 3,    3),
(12,N'ORD-0012', 4, 2, 9000.00,  'RUB', N'111222', '2026-01-06T18:00:00', N'Расходы',   '2026-01-04T14:45:00', 4,    4),

-- Branch 3 (6)
(13,N'ORD-0013', 5, 3, 33000.00, 'RUB', N'333444', '2025-07-25T18:00:00', NULL,         '2025-07-23T11:11:00', 6,    5),
(14,N'ORD-0014', 6, 3, 27000.00, 'RUB', N'555666', '2025-09-10T18:00:00', N'Отпуск',    '2025-09-08T09:09:00', NULL, 6),
(15,N'ORD-0015', 7, 3, 150000.00,'RUB', N'777888', '2025-10-22T18:00:00', N'Покупка',   '2025-10-20T16:40:00', 5,    7),
(16,N'ORD-0016', 8, 3, 41000.00, 'RUB', N'999000', '2025-11-30T18:00:00', NULL,         '2025-11-28T13:35:00', NULL, 8),
(17,N'ORD-0017', 1, 3, 8000.00,  'RUB', N'121314', '2026-01-28T18:00:00', N'Небольшая', '2026-01-26T09:50:00', 6,    1),
(18,N'ORD-0018', 2, 3, 25500.00, 'RUB', N'151617', '2026-02-18T18:00:00', NULL,         '2026-02-16T12:20:00', 5,    2);

SET IDENTITY_INSERT dbo.Cash_order OFF;



SET IDENTITY_INSERT dbo.Order_statuses ON;

INSERT INTO dbo.Order_statuses
(id, Cash_order_id, Status, Installed_in, Installed_by, Comment)
VALUES
(1, 1, N'CREATED',  '2025-09-01T10:15:00', 2, N'Создано'),
(2, 1, N'RESERVED', '2025-09-01T10:16:00', 2, N'Бронь средств'),
(3, 1, N'ISSUED',   '2025-09-02T14:20:00', 1, N'Выдано'),

(4, 3, N'CREATED',  '2025-11-03T09:40:00', 2, N'Создано'),
(5, 3, N'RESERVED', '2025-11-03T09:41:00', 2, N'Бронь'),
(6, 3, N'EXPIRED',  '2025-11-06T09:00:00', 1, N'Истёк срок'),

(7, 7, N'CREATED',  '2025-08-16T12:00:00', 3, N'Создано'),
(8, 7, N'ISSUED',   '2025-08-17T13:00:00', 3, N'Выдано'),

(9, 13,N'CREATED',  '2025-07-23T11:11:00', 6, N'Создано'),
(10,13,N'RESERVED', '2025-07-23T11:12:00', 6, N'Бронь');

SET IDENTITY_INSERT dbo.Order_statuses OFF;




SET IDENTITY_INSERT dbo.Reservation_of_funds ON;

INSERT INTO dbo.Reservation_of_funds
(id, Cash_order_id, Client_account_id, Created_at)
VALUES
(1, 1,  1, '2025-09-01T10:16:00'),
(2, 3,  3, '2025-11-03T09:41:00'),
(3, 7,  7, '2025-08-16T12:01:00'),
(4, 13, 5, '2025-07-23T11:12:00');

SET IDENTITY_INSERT dbo.Reservation_of_funds OFF;




SET IDENTITY_INSERT dbo.Reservation_of_funds_history ON;

INSERT INTO dbo.Reservation_of_funds_history
(id, Status, Set_at, Comment, Reservation_id)
VALUES
(1, N'FROZEN',   '2025-09-01T10:16:00', N'Средства заморожены', 1),
(2, N'CHARGED',  '2025-09-02T14:20:00', N'Списано при выдаче',  1),

(3, N'FROZEN',   '2025-11-03T09:41:00', N'Средства заморожены', 2),
(4, N'RELEASED', '2025-11-06T09:00:00', N'Разморожено: истёк срок', 2),

(5, N'FROZEN',   '2025-08-16T12:01:00', N'Средства заморожены', 3),
(6, N'CHARGED',  '2025-08-17T13:00:00', N'Списано при выдаче',  3),

(7, N'FROZEN',   '2025-07-23T11:12:00', N'Средства заморожены', 4);

SET IDENTITY_INSERT dbo.Reservation_of_funds_history OFF;



SET IDENTITY_INSERT dbo.Company_collectors ON;

INSERT INTO dbo.Company_collectors
(id, Name, Contract_number, Phone, Email, Active)
VALUES
(1, N'ООО Инкассация', N'COL2025-01', N'84957000001', N'cashservice@mail.ru', 1),
(2, N'АО инкассация 2', N'COL2025-02', N'84957000002', N'safe@mail.ru', 1);

SET IDENTITY_INSERT dbo.Company_collectors OFF;



SET IDENTITY_INSERT dbo.Collector_pasport OFF;


INSERT INTO dbo.Collector_pasport
(Number, Series, Issued_by, Issued_date, Validity_period, Active)
VALUES
(N'1111', N'450789', N'МВД Якиманка', '2016-06-06', '2026-06-06', 1),
(N'1112', N'451320', N'МВД Марьино',  '2017-07-07', '2027-07-07', 1),
(N'1113', N'451231', N'МВД Сокол',    '2018-08-08', '2028-08-08', 1),
(N'1114', N'451221', N'МВД Таганский','2019-09-09', '2029-09-09', 1),
(N'9898', N'451321', N'МВД Басманный','2020-10-10', '2030-10-10', 1),
(N'9222', N'451434', N'МВД Арбат',    '2021-11-11', '2031-11-11', 1);





INSERT INTO dbo.Collector
(Surname, Name, MiddleName, Passport_id, Phone, Admitted, Admitted_date, Photo, Company_id)
VALUES
(N'Кккккк',   N'Сссссс', N'Иииии',    2, N'89170001001', 1, '2024-01-10', N'/photos/col/1.jpg', 1),
(N'Беляков',  N'Игорь',  N'Белякович',3, N'89170001002', 1, '2024-01-10', N'/photos/col/2.jpg', 1),
(N'Жуков',    N'Жук',    N'Жукович',  4, N'89170001003', 1, '2024-02-01', N'/photos/col/3.jpg', 2),
(N'Ябидов',   N'Ябида',  N'Ябидович', 5, N'89170001004', 1, '2024-02-01', N'/photos/col/4.jpg', 2),
(N'Усталов',  N'Устал',  N'Усталович',6, N'89170001005', 1, '2024-03-01', N'/photos/col/5.jpg', 1),
(N'Кушаев',   N'Кушаю',  N'Кушаевич', 7, N'89170001006', 1, '2024-03-01', N'/photos/col/6.jpg', 2);



INSERT INTO dbo.Auto_collector
(Company_collectors_id, Number, Model, Year_of_manufacture, Good_condition)
VALUES
(1, N'ФУ123КБ', N'Ford Transit',        2020, 1),
(1, N'ИУ123БК', N'Mercedes Sprinter',   2019, 1),
(2, N'ОМ099ТТ', N'Volkswagen Crafter',  2021, 1),
(2, N'ЛК123КУ', N'GAZelle Next',        2022, 1),
(1, N'ЛР123АП', N'Ford Transit',        2018, 1),
(2, N'ВА123АВ', N'Mercedes Sprinter',   2020, 1);


INSERT INTO dbo.Cash_delivery
(Cash_order_id, Collector_id, Auto_id, Amount)
VALUES
(1,  2, 1, 15000000),
(2,  3, 2, 50000),
(5,  6, 5, 75000),
(8,  4, 3, 42000),
(10, 5, 4, 65000),
(15, 7, 6, 150000);




INSERT INTO dbo.Notifications
(Client_id, Notification_Type, Header, Text, Created_at, Order_id, Employee_id, Target_type, Status, Sent_at)
VALUES
(1, N'SMS',   N'Заказ создан', N'Ваш заказ ORD-0001 создан.', '2025-09-01T10:16:00', 1, NULL, 1, N'SENT', '2025-09-01T10:16:10'),
(1, N'SMS',   N'Заказ готов',  N'Заказ ORD-0001 готов к выдаче.', '2025-09-02T12:00:00', 1, NULL, 1, N'SENT', '2025-09-02T12:00:10'),
(2, N'EMAIL', N'Заказ создан', N'Ваш заказ ORD-0002 создан.', '2025-10-10T11:31:00', 2, NULL, 1, N'SENT', '2025-10-10T11:31:10'),
(NULL, N'EMAIL', N'Новая заявка', N'Поступил заказ ORD-0002 на выдачу.', '2025-10-10T11:32:00', 2, 2, 2, N'SENT', '2025-10-10T11:32:20'),
(3, N'PUSH',  N'Бронь средств', N'Средства по ORD-0003 зарезервированы.', '2025-11-03T09:41:30', 3, NULL, 1, N'SENT', '2025-11-03T09:41:40'),
(3, N'PUSH',  N'Срок истёк',    N'ORD-0003 истёк, средства разморожены.', '2025-11-06T09:00:10', 3, NULL, 1, N'SENT', '2025-11-06T09:00:20');


UPDATE dbo.Cash_order
SET Created_at = '2026-02-15'
WHERE id = 1;

UPDATE dbo.Cash_order
SET Created_at = '2026-02-16'
WHERE id = 3;

INSERT INTO dbo.Cash_delivery (Cash_order_id, Collector_id, Auto_id, Amount)
VALUES (3, 2, 1, 20000);