do $$
begin

    begin

        drop table if exists purchases cascade;
        drop sequence if exists seq_purchases cascade;

    end;

    begin

        create sequence seq_purchases;
        comment on sequence seq_purchases is 'Счётчик внутренних кодов закупок';

        create table purchases (
            id int default nextval('public.seq_purchases'),
            product_id int,
            unit_id int,
            group_id int,
            vendor_id int,
            quan float,
            amount float,
            date_add    timestamp default now(),
            date_id     int);

		comment on table purchases is 'Таблица фактов для учета закупки';

        comment on column purchases.id is 'Код';
        comment on column purchases.product_id is 'Код номенклатуры';
        comment on column purchases.unit_id is 'Код единицы измерения';
        comment on column purchases.group_id is 'Код группы номенклатуры';
        comment on column purchases.vendor_id is 'Код поставщика';
        comment on column purchases.quan is 'Количество';
        comment on column purchases.amount is 'Сумма';
        comment on column purchases.date_add is 'Дата вставки';
        comment on column purchases.date_id is 'Код временного отрезка';

        alter table purchases add constraint pk_purchases primary key (id);
        comment on constraint pk_purchases on purchases is 'Первичный ключ факта закупки';

    end;


    begin

        alter table purchases
        add constraint fk_purchases_product foreign key (product_id) references dim_products(id),
        add constraint fk_purchases_unit foreign key (unit_id) references dim_measurement_units(id),
        add constraint fk_purchases_group foreign key (group_id) references dim_product_groups(id),
        add constraint fk_purchases_vendor foreign key (vendor_id) references dim_vendors(id),
        add constraint fk_purchases_date foreign key (date_id) references dim_time(id);

        comment on constraint fk_purchases_product on purchases is 'Связь с продуктами';
        comment on constraint fk_purchases_unit on purchases is 'Связь с единицами измерения';
        comment on constraint fk_purchases_group on purchases is 'Связь с группами продуктов';
        comment on constraint fk_purchases_vendor on purchases is 'Связь с поставщиками';
        comment on constraint fk_purchases_date on purchases is 'Связь с времемем';

    end;

end $$