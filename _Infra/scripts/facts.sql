do $$
begin

    begin
    
        drop table if exists sale_facts, personnel_facts, dim_employees, dim_companies cascade;
        drop sequence if exists seq_sale_facts, seq_personnel_facts, seq_dim_employees, seq_dim_companies cascade;
    
    end;

    begin -- Это, короче, недостающая таблица компаний

        create sequence seq_dim_companies;

        create table dim_companies (
        id bigint primary key default nextval('seq_dim_companies'),
        external_id bigint,
        name text not null,
        short_name text,
        date_add timestamp default now());
        comment on table dim_companies is 'Компании';

        insert into dim_companies (external_id, name, short_name) values (6, 'ИП Лукьянова Анастасия Игоревна', 'Пиzzбург');

    end;


    begin -- -- Это, короче, недостающая таблица работника

        create sequence seq_dim_employees;

        create table dim_employees (
        id bigint primary key default nextval('seq_dim_employees'),
        external_id bigint,
        firstname text,
        middlename text,
        lastname text,
        date_add timestamp default now());
        comment on table dim_employees is 'Сотрудники';


        insert into dim_employees(external_id, firstname, middlename, lastname ) values (897,'Администратор Barnet','','');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (898,'Татьяна','Сергеевна','Безик');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (899,'Ольга','Вячеславовна','Шипицына');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (900,'Мария','Андреевна','Пакалюк');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (901,'Кристина','','Скубало');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (902,'Татьяна','','Кустикова');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (903,'Анна','','Нагорная');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (904,'Касса 1','','Кафе 1');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (905,'Касса 2','','Кафе 2');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (906,'Доставка','','Доставка');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (907,'Услуги гостиниц','','Услуги гостиниц');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (969,'Алена','Александровна','Кушавина');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (970,'Татьяна','Дмитриевна','Макаренко');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (971,'Валентина','Владимировна','Васильева');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (972,'Наталья','Владимировна','Черная');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (973,'Александр','Викторович','Никулин');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (974,'Татьяна','Владимировна','Быстрова');
        insert into dim_employees(external_id, firstname, middlename, lastname ) values (975,'Яна','Юрьевна','Берг');

    end;

    begin

        create sequence seq_sale_facts;

        create table sale_facts (
        id bigint primary key default nextval('seq_sale_facts'),
        vendor_id bigint,
        companies_id bigint,
        storages_id bigint,
        product_id bigint,
        date_id bigint,
        price float,
        amount float);

        comment on table sale_facts is 'Факты по продажам';

        alter table sale_facts
        add constraint fk_sale_facts_date foreign key (date_id) references dim_data(id),
        add constraint fk_sale_facts_companies foreign key (companies_id) references dim_companies(id),
        add constraint fk_sale_facts_storages foreign key (storages_id) references dim_storages(id),
        add constraint fk_sale_facts_product foreign key (product_id) references dim_products(id);

        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 4531),(select id from dim_data where '2022-02-12' between start_m and finish_m),50.00,50.00);     
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-12' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-13' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-13' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-13' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-13' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-13' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 4528),(select id from dim_data where '2022-02-13' between start_m and finish_m),50.00,50.00);     
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-13' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-14' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 4528),(select id from dim_data where '2022-02-14' between start_m and finish_m),42.50,42.50);     
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-14' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 4531),(select id from dim_data where '2022-02-14' between start_m and finish_m),45.00,45.00);     
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-15' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-15' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-15' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-16' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-16' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-16' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-16' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-16' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 7316),(select id from dim_data where '2022-02-16' between start_m and finish_m),0.00,0.00);       
        insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values ((select id from dim_companies where external_id = 6),(select id from dim_storages where external_id = 41),(select id from dim_products where external_id = 4528),(select id from dim_data where '2022-02-17' between start_m and finish_m),50.00,50.00);     

    end;

    begin

        create sequence seq_personnel_facts;

        create table personnel_facts (
            id bigint default nextval('seq_personnel_facts'),
            employee_id bigint,
            job_id integer,
            work_start timestamp,
            work_end timestamp,
            date_add timestamp default now(),
            date_id bigint);
            comment on table personnel_facts is 'Факты по персоналу';
            
            alter table personnel_facts add constraint pk_personnel_facts primary key (id);

        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1045),null,'2022-01-01 11:52:36','2022-01-01 20:15:30',(select id from dim_data where '2022-01-01' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1044),null,'2022-01-01 11:52:42','2022-01-01 20:15:34',(select id from dim_data where '2022-01-01' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1052),null,'2022-01-01 11:53:47','2022-01-01 20:15:25',(select id from dim_data where '2022-01-01' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 975),null,'2022-01-01 12:00:23','2022-01-01 20:15:40',(select id from dim_data where '2022-01-01' between start_m and finish_m)); 
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1029),null,'2022-01-01 12:28:32',null,(select id from dim_data where '2022-01-01' between start_m and finish_m));                 
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1029),null,'2022-01-02 09:33:05','2022-01-02 21:17:33',(select id from dim_data where '2022-01-02' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1047),null,'2022-01-02 09:41:55','2022-01-02 23:00:22',(select id from dim_data where '2022-01-02' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 975),null,'2022-01-02 09:57:40','2022-01-02 23:00:27',(select id from dim_data where '2022-01-02' between start_m and finish_m)); 
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1004),null,'2022-01-02 10:02:10','2022-01-02 23:00:31',(select id from dim_data where '2022-01-02' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1055),null,'2022-01-02 10:08:30','2022-01-02 23:00:35',(select id from dim_data where '2022-01-02' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1008),null,'2022-01-02 17:46:15','2022-01-02 21:26:10',(select id from dim_data where '2022-01-02' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1047),null,'2022-01-03 09:40:15','2022-01-03 23:19:09',(select id from dim_data where '2022-01-03' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1052),null,'2022-01-03 09:40:55','2022-01-03 22:10:40',(select id from dim_data where '2022-01-03' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1020),null,'2022-01-03 09:52:23','2022-01-03 23:19:23',(select id from dim_data where '2022-01-03' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1004),null,'2022-01-03 10:50:29','2022-01-03 23:19:19',(select id from dim_data where '2022-01-03' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1055),null,'2022-01-03 13:00:49','2022-01-03 13:01:27',(select id from dim_data where '2022-01-03' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1047),null,'2022-01-04 09:40:19','2022-01-04 23:06:34',(select id from dim_data where '2022-01-04' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1020),null,'2022-01-04 09:45:03','2022-01-04 23:06:41',(select id from dim_data where '2022-01-04' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1044),null,'2022-01-04 09:51:45','2022-01-04 23:06:48',(select id from dim_data where '2022-01-04' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1045),null,'2022-01-04 09:51:50','2022-01-04 23:06:54',(select id from dim_data where '2022-01-04' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1029),null,'2022-01-05 09:31:27','2022-01-05 20:59:02',(select id from dim_data where '2022-01-05' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1044),null,'2022-01-05 09:35:06','2022-01-05 23:05:30',(select id from dim_data where '2022-01-05' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1045),null,'2022-01-05 09:35:14','2022-01-05 23:05:39',(select id from dim_data where '2022-01-05' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 975),null,'2022-01-05 09:57:08','2022-01-05 23:05:34',(select id from dim_data where '2022-01-05' between start_m and finish_m)); 
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1055),null,'2022-01-05 10:01:48','2022-01-05 23:05:15',(select id from dim_data where '2022-01-05' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1029),null,'2022-01-06 09:31:45','2022-01-06 20:40:18',(select id from dim_data where '2022-01-06' between start_m and finish_m));
        insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ((select id from dim_employees where external_id = 1008),null,'2022-01-06 09:45:44','2022-01-06 22:15:12',(select id from dim_data where '2022-01-06' between start_m and finish_m));

    end;

end $$;