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
        ticket_number int,
        price float,
        amount float,
        header text);

        comment on table sale_facts is 'Факты по продажам';

        alter table sale_facts
        add constraint fk_sale_facts_date foreign key (date_id) references dim_data(id),
        add constraint fk_sale_facts_companies foreign key (companies_id) references dim_companies(id),
        add constraint fk_sale_facts_storages foreign key (storages_id) references dim_storages(id),
        add constraint fk_sale_facts_product foreign key (product_id) references dim_products(id);

    end;

    begin

        create sequence seq_personnel_facts;

        create table personnel_facts (
            id bigint default nextval('seq_personnel_facts'),
            employee_id bigint,
            job_id integer,
            date_id bigint);
            comment on table personnel_facts is 'Факты по персоналу';
            
            alter table personnel_facts add constraint pk_personnel_facts primary key (id);

    end;

end $$;