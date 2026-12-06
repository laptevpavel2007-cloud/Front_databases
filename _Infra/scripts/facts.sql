do $$
begin

    begin
    
        drop table if exists dim_jobs, sale_facts, personnel_facts, dim_employees, dim_companies, dim_payment_types cascade;
        drop sequence if exists seq_dim_jobs, seq_sale_facts, seq_personnel_facts, seq_dim_employees, seq_dim_companies, seq_dim_payment_types cascade;
    
    end;

    begin

        create sequence seq_dim_payment_types;

        create table dim_payment_types (
            id bigint primary key default nextval('seq_dim_payment_types'),
            external_id bigint,
            name text,
            payment_flag int,
            payment_class text);
        comment on table dim_payment_types is 'Способы оплаты';

        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (211,'Наличные',1,'Наличные');        
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (212,'USD',2,'Наличные');             
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (213,'Мастер карта',4,'Безналичные'); 
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (214,'Карта клиента',0,'Безналичные');
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (216,'Безнал',0,'Безналичные');       
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (217,'AMEX',0,'Безналичные');         
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (218,'Сдача',6,'Сдача');              
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (220,'Талон',0,'Безналичные');        
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (226,'Безнал',4,'Безналичные');       
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (227,'Корректировка',3,'Прочее');     
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (250,'Безнал',9,'Прочее');            
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (251,'GIFT CARD',5,'Прочее');         
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (261,'Интернет магазин',8,'Прочее');  
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (263,'PRE-MASTER',4,'Безналичные');   
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (264,'PRE-AMEX',4,'Безналичные');     
        insert into dim_payment_types (external_id, name, payment_flag, payment_class) values (266,'PRE-VISA',4,'Безналичные');     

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

        create sequence seq_dim_jobs;
        
        create table dim_jobs (
            id bigint primary key default nextval('seq_dim_jobs'),
            external_id bigint,
            name text,
            rate_per_hour numeric(10,2));
        comment on table dim_jobs is 'Должности';

        insert into dim_jobs (external_id, name) values (0,'');                          
        insert into dim_jobs (external_id, name) values (780008,'Оператор, бармен');     
        insert into dim_jobs (external_id, name) values (7191957,'Повар');               
        insert into dim_jobs (external_id, name) values (9143804,'Технический работник');
        insert into dim_jobs (external_id, name) values (8166862,'Администратор'); 

    end;

    begin
    
        create sequence seq_sale_facts;

        create table sale_facts (
            id bigint primary key default nextval('seq_sale_facts'),
            date_id bigint, 
            companies_id bigint,
            storages_id bigint,
            payment_type_id bigint,
            operation text,
            amount float,
            constraint chk_sale_facts_operation check (operation in ('Продажа', 'Возврат')));
        comment on table sale_facts is 'Факты по продажам';

        alter table sale_facts
        add constraint fk_sale_facts_date foreign key (date_id) references dim_data(id),
        add constraint fk_sale_facts_companies foreign key (companies_id) references dim_companies(id),
        add constraint fk_sale_facts_storages foreign key (storages_id) references dim_storages(id),
        add constraint fk_sale_facts_payment foreign key (payment_type_id) references dim_payment_types(id);

    end;

    begin
    
        create sequence seq_personnel_facts;
        
        create table personnel_facts (
            id bigint default nextval('seq_personnel_facts'),
            employee_id bigint,
            job_id bigint,
            date_id bigint,
            hours numeric(10,2));
        comment on table personnel_facts is 'Факты по персоналу';

        alter table personnel_facts add constraint pk_personnel_facts primary key (id);

        alter table personnel_facts
        add constraint fk_personnel_facts_employee foreign key (employee_id) references dim_employees(id),
        add constraint fk_personnel_facts_job foreign key (job_id) references dim_jobs(id),
        add constraint fk_personnel_facts_date foreign key (date_id) references dim_data(id);

    end;

end $$;