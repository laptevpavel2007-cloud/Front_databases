use Front;

select 'insert into dim_employees(external_id, firstname, middlename, lastname ) values ('
    + cast(personid as varchar(max)) + ','
    + [firstname] + ','
    + [middlename] + ','
    + [lastname] + ');'
as [sql]
from [personnel];

select 'insert into dim_companies(external_id, name, short_name ) values ('
    + cast(ID as varchar(max)) + ','
    + [CompanyName] + ','
    + [ShortName] + ');'
as [sql]
from [bm_Companies];

with cte_source as
(
select
    t2.CompanyID as company_id,
    t1.StorageID as storage_id,
    t1.BludoID as product_id,
    t1.TicketDate as sale_date,
    t1.price,
    t1.amount
from dbo.vw_SalesTicketInfo as t1
left join dbo.storages as t2 on t1.StorageID = t2.ID
where t1.TicketDate >= datefromparts(2022, 1, 1) and t1.TicketDate < datefromparts(2022 + 1, 1, 1) 
and t1.PreviewGroupType = 'POS' and t1.Status = 0
)
select 'insert into sale_facts (companies_id, storages_id, product_id, date_id, price, amount) values (' +
    '(select id from dim_companies where external_id = ' + cast(company_id as varchar(20)) + ')' + ',' +
    '(select id from dim_storages where external_id = ' + cast(storage_id as varchar(20)) + ')' + ',' +
    '(select id from dim_products where external_id = ' + cast(product_id as varchar(20)) + ')' + ',' +
    '(select id from dim_data where ''' + cast(cast(sale_date as date) as varchar(10)) + ''' between start_m and finish_m),' +
    cast(price as varchar(30)) + ',' +
    cast(amount as varchar(30)) + ');'
as [sql]
from cte_source;

select
    'insert into personnel_facts (employee_id, job_id, work_start, work_end, date_id) values ('
    + '(select id from dim_employees where external_id = ' + cast(try_cast(j.loginid as int) as varchar(max)) + '),'
    + isnull(w.PositionID, 'null') + ','
    + '''' + convert(varchar(19), j.dater, 120) + ''','
    + isnull('''' + convert(varchar(19), iif(n.transtype = 387, n.dater, null), 120) + '''', 'null') + ','
    + '(select id from dim_data where ''' + convert(varchar(10), j.dater, 23) + ''' between start_m and finish_m));'
    as [sql]
from dbo.journal as j
outer apply (
    select top 1 transtype, dater from dbo.journal
    where loginid = j.loginid and transtype in (386, 387) and transnumber > j.transnumber order by transnumber
) as n
outer apply (
    select top 1 PositionID from dbo.bm_WorkHours
    where PersonID = try_cast(j.loginid as int) and cast(DateR as date) = cast(j.dater as date) order by ID
) as w
where j.transtype = 386 and j.dater >= '20220101' and j.dater <  '20230101' and cast(j.loginid as int) is not null;