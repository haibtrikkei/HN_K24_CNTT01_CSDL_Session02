create database db_k24_cntt1_session02;
use db_k24_cntt1_session02;
create table province(
	prov_id char(10) not null primary key,
    prov_name varchar(100) not null unique,
    created_date date not null,
    area float check (area>=0),
    population int check(population>=0) default 1000
);

create table district(
	dist_id int auto_increment primary key,
    prov_id char(10) not null,
    dist_name varchar(100) not null,
    created_date date default '1970-01-01',
    area float check(area>=0),
    population int check(population>=0) default 100,
    foreign key(prov_id) references province(prov_id),
    unique(prov_id,dist_name)
);

select * from province;

insert into province(prov_id,prov_name,created_date,area,population) values
('hn','Hà Nội','1973-06-24',30000,12000000),
('tphcm','TP. Hồ Chí Minh','1973-06-24',45000,14000000),
('hp','Hải Phòng','1974-12-12',25000,8000000);

insert into district(prov_id,dist_name,created_date,area,population) values
('hn','Gia Lâm','1973-08-11',2000,200000);

insert into district(prov_id,dist_name,created_date,area,population) values
('hn','Hoàn Kiếm','1973-06-24',8000,300000);

insert into district(prov_id,dist_name,created_date,area,population) values
('hp','Gia Lâm','1983-08-11',1000,150000);





