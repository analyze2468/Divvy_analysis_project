-- 1. 创建数据库
create database if not exists divvy_analysis default character set utf8mb4 collate utf8mb4_general_ci;
use divvy_analysis;

-- 2. 骑行主表 ride_trip
create table if not exists ride_trip (
    ride_id varchar(100) primary key,
    rideable_type varchar(50),
    started_at datetime,
    ended_at datetime,
    start_station_id varchar(100),
    start_station_name varchar(200),
    end_station_id varchar(100),
    end_station_name varchar(200),
    start_lat decimal(12,8),
    start_lng decimal(12,8),
    end_lat decimal(12,8),
    end_lng decimal(12,8),
    member_casual varchar(30),
    is_valid tinyint default 1
) engine=InnoDB default charset utf8mb4;

create index idx_trip_start on ride_trip(started_at);
create index idx_trip_ssid on ride_trip(start_station_id);
create index idx_trip_esid on ride_trip(end_station_id);
create index idx_trip_member on ride_trip(member_casual);

-- 3. 站点维表 station_dim
create table if not exists station_dim (
    station_dim_id int auto_increment primary key,
    station_id varchar(100),
    station_name varchar(200),
    lat decimal(12,8),
    lng decimal(12,8),
    district varchar(100),
    version_start datetime,
    version_end datetime,
    is_current tinyint default 1
) engine=InnoDB default charset utf8mb4;
create index idx_station_sid on station_dim(station_id);

-- 4. 气象表 weather_hour
create table if not exists weather_hour (
    w_id int auto_increment primary key,
    w_datetime datetime,
    temp decimal(6,2),
    humidity decimal(6,2),
    wind_speed decimal(6,2),
    precipitation decimal(6,2),
    is_rain tinyint
) engine=InnoDB default charset utf8mb4;
create index idx_weather_dt on weather_hour(w_datetime);

-- 5. 时间维表 calendar_dim
create table if not exists calendar_dim (
    c_id int auto_increment primary key,
    dt date,
    year int,
    month int,
    day int,
    weekday int,
    week_num int,
    is_workday tinyint
) engine=InnoDB default charset utf8mb4;

-- 6. 节假日表 us_federal_holidays
create table if not exists us_federal_holidays (
    h_id int auto_increment primary key,
    holiday_date date,
    holiday_name varchar(200)
) engine=InnoDB default charset utf8mb4;

use divvy_analysis;
show tables;
-- 【导入示例，按需修改文件名再执行】
-- 导入骑行订单（改路径和文件名）
/*
 load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202512-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202601-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202602-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202603-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202604-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202605-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202606-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202607-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202608-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202609-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202610-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;

load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/csv/202611-divvy-tripdata.csv'
into table ride_trip
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(ride_id,rideable_type,started_at,ended_at,start_station_id,start_station_name,end_station_id,end_station_name,start_lat,start_lng,end_lat,end_lng,member_casual)
set is_valid = 1;


-- 导入气象
load data local infile 'D:/divvy_csv/chicago_hourly_weather_2025-12_2026-11.csv'
into table weather_hour
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(w_datetime,temp,humidity,wind_speed,precipitation,is_rain);

-- 导入时间维表
load data local infile 'D:/Users/H/Desktop/Agent自动项目库/数分实战学习笔记/共享单车sql实战项目/calendar_dim_2025-12_2026-11（对应时间的日历）.csv'
into table calendar_dim
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(dt,year,month,day,weekday,week_num,is_workday);

-- 导入节假日
load data local infile 'D:/divvy_csv/us_federal_holidays_2025_2026.csv'
into table us_federal_holidays
character set utf8mb4
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(holiday_date,holiday_name);
*/

# ---------------------------------数据准备检验--------------------------------

/*
 (1)工程化数据预处理方法：拒绝delete/update，直接select后进行create table __ as ()
 (2)几百万数据题量的数据分析不要select * from table，可以限制行数select * from table limit 0,1000;
 (3)单车收费业务背景：
 年会员：经典车前45分钟免费，超时后0.2美元/分种
 日票：单次3h免费，超时同样计费
   * */
show databases;
use divvy_analysis;
show tables;
select * from ride_trip limit 0,1000;
select count(*) from ride_trip;   # 共：638,6282
select count(is_valid) from ride_trip where is_valid=1;
# is_valid标记正常/不正常的列1/0
alter table ride_trip add column is_valid tinyint null;
update ride_trip set is_valid=1;
alter table ride_trip drop column is_valid;
# 查看是否有缺失值
select * from ride_trip where ended_at=null;   # 0
# 查看是否有错误值（started_at>ended_at）
select * from ride_trip where started_at>ended_at; 
# ----------------------------------数据清洗-----------------------------------------
create table ride_trip1 as(
with
data as (select *,case when started_at>=ended_at then 0 else null end as is_valid from ride_trip),
data1 as (select * from data where is_valid is null), # 638,6033完成对非正常日期的清洗，非正常：249
data2 as (select * from data1 where end_lat is not null ),   # 开始的经纬度没有null，结束的经纬度有5169个null！
# 解决办法：删除所有含有空值的起始站点+起始经纬度。结果：4268324属于偏差过大，所有保留起始站点为空值的情况（路边停车！），最后共记638,0864个正常数据
data3 as (select member_casual,count(1) from data2 group by member_casual), # 散客：2263906，会员：4116958
data4 as (select *,(ended_at-started_at) as ride_time_diff from data2)  # 骑行时间列+单位秒
select *from data4);     # 将清洗后的表格创建成新的表

# ----------------------------------数据检验-----------------------------------------
show tables;
select * from ride_trip1 limit 0,100;

#----------------------------------数据分析--------------------------------------------

# 方式一：对（不同使用时长+不同车型+不同用户）进行分层

/*
 分层标准：
 （1）会员+电车：60<time<900(短途付费)、900<=time<2700(中短途付费)、2700<=time<10800(长腿付费)、time>=10800(超长途付费)
 （2）会员+普通车：60 ≤ time ＜ 2700 → then 'A_会员普通车_免费骑行'，time ≥ 2700 → then 'A_会员普通车_超时付费'
 （3）散客+电车：60 ≤ time ＜ 10800 → then 'D_散客电车_日票免费电动',  time ≥ 10800 → then 'D_散客电车_日票超时付费电动'
 （4）散客+普通车： 60 ≤ time ＜ 10800 → then 'C_散客普通车_日票免费'，time ≥ 10800 → then 'C_散客普通车_日票超时付费'
 注意：time＜60 → then 'biz_疑似误触'
 
   */
select rideable_type from ride_trip1 group by rideable_type; # 单车类型分俩类！！！
# 分层
select *,
case 
	when ride_time_diff<60 then '疑似误触'
	when member_casual='member' and rideable_type='electric_bike' and ride_time_diff between 60 and 900 then '会员_电车_短途付费'
	when member_casual='member' and rideable_type='electric_bike' and ride_time_diff between 900 and 2700 then '会员_电车_中短途付费'
	when member_casual='member' and rideable_type='electric_bike' and ride_time_diff between 2700 and 10800 then '会员_电车_长途付费'
	when member_casual='member' and rideable_type='electric_bike' and ride_time_diff>=10800 then '会员_电车_超长途付费'
	when member_casual='member' and rideable_type='classic_bike' and ride_time_diff between 60 and 2700 then '会员_普通车_免费'
	when member_casual='member' and rideable_type='classic_bike' and ride_time_diff>=2700  then '会员_普通车_超时付费'
	when member_casual='casual' and rideable_type='electric_bike' and ride_time_diff between 60 and 10800 then '散客_电车_日票免费'
	when member_casual='casual' and rideable_type='electric_bike' and ride_time_diff>=10800  then '散客_电车_超时付费'
    when member_casual='casual' and rideable_type='classic_bike' and ride_time_diff between 60 and 10800 then '散客_普通车_日票免费'
	when member_casual='casual' and rideable_type='classic_bike' and ride_time_diff>=10800  then '散客_普通车_超时付费'
end as ride_time_label
from ride_trip1 limit 0,1000;

# 看分布
create table ride_trip2 as(
with
data as(select *,
case 
	when ride_time_diff<60 then '疑似误触'
	when member_casual='member' and rideable_type='electric_bike' and ride_time_diff between 60 and 900 then '会员_电车_短途付费'
	when member_casual='member' and rideable_type='electric_bike' and ride_time_diff between 900 and 2700 then '会员_电车_中短途付费'
	when member_casual='member' and rideable_type='electric_bike' and ride_time_diff between 2700 and 10800 then '会员_电车_长途付费'
	when member_casual='member' and rideable_type='electric_bike' and ride_time_diff>=10800 then '会员_电车_超长途付费'
	when member_casual='member' and rideable_type='classic_bike' and ride_time_diff between 60 and 2700 then '会员_普通车_免费'
	when member_casual='member' and rideable_type='classic_bike' and ride_time_diff>=2700  then '会员_普通车_超时付费'
	when member_casual='casual' and rideable_type='electric_bike' and ride_time_diff between 60 and 10800 then '散客_电车_日票免费'
	when member_casual='casual' and rideable_type='electric_bike' and ride_time_diff>=10800  then '散客_电车_超时付费'
    when member_casual='casual' and rideable_type='classic_bike' and ride_time_diff between 60 and 10800 then '散客_普通车_日票免费'
	when member_casual='casual' and rideable_type='classic_bike' and ride_time_diff>=10800  then '散客_普通车_超时付费'
end as ride_time_label
from ride_trip1),
data1 as (select ride_time_label,count(1) as type_num from data group by ride_time_label)
select * from data1 order by type_num desc) ;

#  骑行订单标签分布统计报告

/*标签分布：
散客_电车_日票免费：1652879
会员_电车_短途付费：1385675
会员_普通车_免费：919492
会员_电车_中短途付费：880427
会员_电车_长途付费：549951
散客_普通车_日票免费：485744
会员_普通车_超时付费：300421
疑似误触：110619
散客_普通车_超时付费：42496
散客_电车_超时付费：33361
会员_电车_超长途付费：19799

业务小结：
1.免费骑行订单体量突出，多为短时通勤，是基础骑行流量；
2.各类付费订单更容易带来车辆跨站点转移，是供需错配分析的重点；
3.疑似误触订单单独标记，后续建模可按需剔除；
4.会员的长距离骑行需求更强，会员与散客骑行行为存在明显差异。

备注：数据集体量较大，保存本次查询快照，防止重复查询消耗内存。*/



# 方式二：出行画像的平均分布和时段问题
show databases;
use divvy_analysis;
show tables;
select * from calendar_dim;
select * from us_federal_holidays;
select * from ride_trip1 limit 0,100;
select avg(ride_time_diff) as avg_time from ride_trip1;  #平均： 39500.2952 秒

# 出行时间口径：需求（每一个出行时间多能精准对应口径）
/*工作日早高峰：6点 9点
工作日晚高峰：17点 20点
工作日平峰：9点 17点
工作日低峰：20点 6点
周末/节假日高峰：10点 18点
周末/节假日低峰：22点 5点
周末/节假日平峰：剩余
节假日参考：us_federal_holidays和calderal_dim*/

# 思路：先拼接calendar_dim和us_federal_holidays表，产生一年所有日期的定义（周中/周末/节假日），其次整体拼接ride_trip1表对应所有数据的日历时间产生指标;
# 产生日期对用日期分组表
create table ride_trip_date as (with 
data as (select * 
from calendar_dim as c left join us_federal_holidays as u
on c.dt=u.holiday_date), # 拼接日历和节假日日期
data1 as (select count(1) from data where h_id is not null),  # 只有14个节假日属于2025 12月1日(周一)-202611月30日
data2 as (select c_id,dt,is_workday,holiday_name,
case when holiday_name is null and is_workday=1 then '工作日'
when holiday_name is null and is_workday=0 then '周末'
when holiday_name is not null then '节假日'
end as date_label from data),
data3 as (select dt,date_label from data2)            # 对所有的365个日期标记周中/周末/节假日
select * from data3);  # 放入ride_trip_date表中
# 主表和日期
-- 知识点补充：date():拿日期，time():拿时间
create table ride_trip_label( with 
data as (select started_at,date(started_at) as d,time(started_at) as t from ride_trip1),
data1 as (select * from data as rt inner join ride_trip_date as rd
on rt.d=rd.dt),# 对应日期后表拼接
data2 as (select *,
case
when date_label = '工作日' and t >= '06:00:00' and t < '09:00:00' then '工作日-早高峰'
when date_label = '工作日' and t >= '17:00:00' and t < '20:00:00' then '工作日-晚高峰'
when date_label = '工作日' and t >= '09:00:00' and t < '17:00:00' then '工作日-平峰'
when date_label = '工作日' and (t >= '20:00:00' or t < '06:00:00') then '工作日-低峰'
when date_label = '周末' and t >= '10:00:00' and t < '18:00:00' then '周末—高峰'
when date_label = '周末' and (t >= '22:00:00' or t < '05:00:00') then '周末—低峰（深夜）'
when date_label = '周末' and t >= '05:00:00' and t < '10:00:00' then '周末—早平峰'
when date_label = '周末' and t >= '18:00:00' and t < '22:00:00' then '周末—晚平峰'
when date_label = '节假日' and t >= '10:00:00' and t < '18:00:00' then '节假日-高峰'
when date_label = '节假日' and (t >= '22:00:00' or t < '05:00:00') then '节假日-低峰（深夜）'
when date_label = '节假日' and t >= '05:00:00' and t < '10:00:00' then '节假日-早平峰'
when date_label = '节假日' and t >= '18:00:00' and t < '22:00:00' then '节假日-晚平峰'
else '未知时段'
end as time_class from data1) 
select * from data2);
# 检验数据不同时段分布数据
select * from ride_trip_label limit 0,1000;

# 生成以开始时间为参考的label
create table ride_trip_label1 as(select time_class,count(1) as class_num from ride_trip_label group by time_class order by class_num desc);
# 最后结果
select * from ride_trip_label1;  # 检验完成无未知字段

# ----------------------------------------对结束事件进行time_class标记------------------------------------------
create table ride_trip_label2( with 
data as (select ended_at,date(ended_at) as d,time(ended_at) as t from ride_trip1),
data1 as (select * from data as rt inner join ride_trip_date as rd
on rt.d=rd.dt),# 对应日期后表拼接
data2 as (select *,
case
when date_label = '工作日' and t >= '06:00:00' and t < '09:00:00' then '工作日-早高峰'
when date_label = '工作日' and t >= '17:00:00' and t < '20:00:00' then '工作日-晚高峰'
when date_label = '工作日' and t >= '09:00:00' and t < '17:00:00' then '工作日-平峰'
when date_label = '工作日' and (t >= '20:00:00' or t < '06:00:00') then '工作日-低峰'
when date_label = '周末' and t >= '10:00:00' and t < '18:00:00' then '周末—高峰'
when date_label = '周末' and (t >= '22:00:00' or t < '05:00:00') then '周末—低峰（深夜）'
when date_label = '周末' and t >= '05:00:00' and t < '10:00:00' then '周末—早平峰'
when date_label = '周末' and t >= '18:00:00' and t < '22:00:00' then '周末—晚平峰'
when date_label = '节假日' and t >= '10:00:00' and t < '18:00:00' then '节假日-高峰'
when date_label = '节假日' and (t >= '22:00:00' or t < '05:00:00') then '节假日-低峰（深夜）'
when date_label = '节假日' and t >= '05:00:00' and t < '10:00:00' then '节假日-早平峰'
when date_label = '节假日' and t >= '18:00:00' and t < '22:00:00' then '节假日-晚平峰'
else '未知时段'
end as time_class1 from data1) 
select * from data2);
# 生成以结束时间为参考的label
create table ride_trip_label3 as(select time_class1,count(1) as class_num from ride_trip_label2 group by time_class1 order by class_num desc);

select * from ride_trip_label2 limit 100;

  # 注意：time_class对应订单开始时间，time_class1对应订单结束时间！！！！！

# ---------------------------站点分析（每小时不同站点的流量分析）----------------------------------
/*口径：
第一层：时间分组（time_class标签+具体的第几小时）
第二层：站点对应（在具体的小时内所有站点的输入和输出）
第三层: 站点净流入
注意：此分析是基于站点在对应时间的相对流入，偏向于流量分析，不考虑站点原有的车俩，所有存在负数，此题不考虑人工调度核心是用于分析趋势进行调度分析。
注意2：无固定站点的无名站点忽略，核心考虑每个站点的情况。

技术（建模）问题：
（1）对订单开不同时间/不同站点进行时间段划分
（2）对不同的时间段收集站点+每个站点在对应时间段输入和输出+计算净输入
（3）破解点：从订单数据————两个站点为维度数据表（时间段+站点name+入站/出站数量）
重点：站点在某个时间段入站=用户在某个时间段结束用车，站点在某个时间段出战=用户在某个时间段开始用车！！！
**/

# 对时间分组
show databases;
use divvy_analysis;
show tables;
select * from ride_trip_label1 limit 0,100;
select * from ride_trip1 limit 0,100;

# cte————————出站事件output_things
create table output_things as(
with 
data as (select rl.started_at,rl.start_station_name,r1.time_class
from ride_trip1 as rl inner join ride_trip_label as r1 
on rl.started_at=r1.started_at),
data1 as (select hour(started_at) as hour_at,time_class,start_station_name from data where start_station_name is not null), # 清除无名站点
data2 as (select hour_at,time_class,start_station_name,count(1) as output_num from data1 group by hour_at,time_class,start_station_name)
select * from data2);

# 出站检验：select * from output_things  where hour_at=8 limit 1000;

# cte————————入站事件intput_things
create table input_things as(with
data as (select rl.ended_at,rl.end_station_name,r1.time_class1
from ride_trip1 as rl inner join ride_trip_label2 as r1 
on rl.ended_at=r1.ended_at),
data1 as (select hour(ended_at) as hour_at,time_class1,end_station_name from data where end_station_name is not null),  # 清除无名站点
data2 as (select hour_at,time_class1,end_station_name,count(1) as input_num from data1 group by hour_at,time_class1,end_station_name)
select * from data2);

# 入站检验：select * from input_things  where hour_at=8 limit 1000;

create table station_information as (with 
data as (select hour_at,time_class1 as time_class,end_station_name as station_name,input_num as move_num,'入站' as type from input_things
union all
select hour_at,time_class,start_station_name as station_name,output_num as move_num,'出站' as type from output_things), # 对入站和出战两事件进行列拼接
data1 as (select hour_at,time_class,station_name,
sum(case when type='入站' then move_num else 0 end)as 'input_thing',  # 聚合优先，case when 算一个if条件判断！！！
sum(case when type='出站' then move_num else 0 end)as 'output_thing'
from data 
group by hour_at,time_class,station_name),
data2 as (select *,(input_thing-output_thing)as relative_input_thing from data1)
select * from data2);


# 检验数据：

select * from station_information limit 10000;

select hour_at,sum(relative_input_thing) from station_information where hour_at=9 group by hour_at;  # 770不为零的解释：不能单纯的解释为有外部条件影响，可能有些订单8：50骑行，9：10到达

select sum(relative_input_thing) from station_information;  # 差额1.24%，归因：所有无名订单已剔除，可能存在外部调运！
# 检验hour_at=0，station_name为Glenwood Ave & Touhy Ave的所有出站和入站信息（更改分组的颗粒度）
select hour_at,station_name,sum(input_thing),sum(output_thing),sum(relative_input_thing) from station_information
group by hour_at,station_name having hour_at=0 and station_name='Glenwood Ave & Touhy Ave';  




# ---------------------------  OD通勤潮汐分析 ----------------------------------
/*指标解释（站点之间的潮汐情况）：
（1）例子：工作日O大量居民区，D大量办公区，晚高峰相反
O：出发站点
D：到达站点
（2）字段：hour_at(订单开始时间的时段)+time_class(对应时间的标签)+order_start(订单开始站点)+order_end(订单结束站点)+num(相同情况的数量)
口径解释：
（3）hour_at解释：hour_at仅针对开始时间时段的归类，（注意：孤立站点分析的hour_at是由开始时间和结束时间共同构成）
（4）无名站点参与考虑！！！*/

show tables;
select * from ride_trip_label limit 100;

select * from ride_trip1 limit 100;

create table OD_station as ( with 
data as (select hour(r1.started_at) as hour_at,rl.time_class,r1.start_station_name,r1.end_station_name
from ride_trip_label as rl
inner join ride_trip1 as r1
on rl.started_at=r1.started_at),
data1 as (select hour_at,time_class,start_station_name,end_station_name,count(1) as order_num from data group by hour_at,time_class,start_station_name,end_station_name)
select * from data1);

# 数据检验
select * from OD_station;
select * from OD_station where hour_at=8 and start_station_name is not null and end_station_name is not null and order_num=432;  
#同一时段同一起始站点最大数量：432
#站点起：canal st & madison st ，结束：michigan ave & washington st

# --------------------------------潮汐分析-----------------------------------

-- 看哪些站点可能是工作日早高峰工作区/居民区（6点9点）
with  
info as (select * from OD_station 
where hour_at between 6 and 8 and time_class='工作日-早高峰'and start_station_name is not null and end_station_name is not null),  # (口径：早高峰+有起始站点非空)数据基与早高峰！！！
info1 as (select start_station_name,sum(order_num) as workday_sum_num
from info
group by start_station_name 
order by workday_sum_num desc limit 10),  # 口径：在早高峰+起始站点总数
-- 结果：前十个订单起点+早高峰最多的地区
info2 as (select end_station_name,sum(order_num) as workday_sum_num
from info
group by end_station_name 
order by workday_sum_num desc limit 10)  # 口径：在早高峰+结束站点总数
-- 结果：前十个订单终点+早高峰最多的地区
select * from info1;


-- 看哪些站点可能是工作日晚高峰工作区/居民区（17点到20点）
with
info as (select * from OD_station 
where hour_at between 17 and 19 and time_class='工作日-晚高峰'and start_station_name is not null and end_station_name is not null), # (口径：晚高峰+有起始站点非空)数据基与晚高峰！！！
info1 as (select start_station_name,sum(order_num) as workday_sum_num
from info
group by start_station_name 
order by workday_sum_num desc limit 10),  # 口径：在晚高峰+起始站点总数
-- 结果：前十个订单起点+晚高峰最多的地区
info2 as (select end_station_name,sum(order_num) as workday_sum_num
from info
group by end_station_name 
order by workday_sum_num desc limit 10)  # 口径：在晚高峰+结束站点总数
-- 结果：前十个订单终点+晚高峰最多的地区
select *from info1;

# ----------------------------------------------------------------------------------------------------------------------------------------d

-- 看哪些站点可能是周末高峰（10点到18点）
with
info as (select *
from OD_station 
where hour_at between 10 and 17 and time_class='周末—高峰' and start_station_name is not null and end_station_name is not null),# 周末高峰+站点非空
info1 as (select start_station_name,sum(order_num) as weekend_sum_num 
from info group by start_station_name
order by weekend_sum_num desc limit 10),
-- 结果：周末高峰订单开始情况
info2 as (select end_station_name,sum(order_num) as weekend_sum_num from info group by end_station_name 
order by weekend_sum_num desc limit 10)
select * from info1;
-- 结果：周末高峰订单结束情况



-- 看哪些站点可能是周节假日高峰（10点到18点）
with
info as (select *
from OD_station 
where hour_at between 10 and 17 and time_class='节假日-高峰' and start_station_name is not null and end_station_name is not null),# 节假日高峰+站点非空
info1 as (select start_station_name,count(1) as vaction_sum_num 
from info group by start_station_name
order by vaction_sum_num desc limit 10),
-- 结果：节假日高峰订单开始情况
info2 as (select end_station_name,count(1) as vaction_sum_num from info group by end_station_name 
order by vaction_sum_num desc limit 10)
select * from info2;
-- 结果：节假日高峰订单结束情况

# 结合周末和节假日分析：Navy Pier 为著名游玩区域！！！

/*
综合分析结论：
（1）居民区：Clark St & Elm St（早高峰：5578，晚高峰：7197）/State & Chicago Ave（早高峰：5208，晚高峰：7303）;
原因：工作日早高峰的订单起点和晚高峰的订单终点重和，推测为居民区
（2）工作区：Clinton St & Washington Blvd 2（早高峰：10794，晚高峰：9834）/Canal St & Madison St（早高峰：9876，晚高峰：9155）/Clinton St & Jackson Blvd（早高峰：9859，晚高峰：7751）/Wells St & Hubbard St（早高峰：8764，晚高峰：8086）   
原因：工作日早高峰的订单终点和晚高峰的订单起点重和，推测为居民区
（3）特殊地区1：例如Navy Pier 工作日早高峰（0人开始订单，2731人结束订单），工作日晚高峰（订单开始15482，订单结束13677），综合分析此地可能为旅游景点，并且早上几乎无人出没！
（4）特殊地区2：例如Clinton St & Washington Blvd 2 工作日早高峰（10732人开始订单，10794人结束订单），工作日晚高峰（9834人开始订单，6185人结束订单），综合分析此地可能是大型公共场所，无论何种高峰都活跃！
*/



# --------------------------------外因分析-----------------------------------

-- 节假日因素(订单视角)：
/* 口径：同一为放假日期（周末）和节假日比较，同时控制节假日数和周末日数相同！！！
 注意：不用工作日，因为大部分节假日属于休息日
 借助OD潮汐分析数据分析：订单视角+无名站点
 */
select * from OD_station;
#  

# 确定所有数据中有几个周末日和几个节假日
show tables;
select *from us_federal_holidays;
with 
data as (select dt,
case 
	when is_workday=0 then '周末'
	else '工作日'
	end as date_label
from calendar_dim),
data1 as (select holiday_date,holiday_name from us_federal_holidays),
data2 as(select * from data as d
left join data1 as d1
on d.dt=d1.holiday_date),
data3 as(select *,
case 
	when holiday_date is not null then '节假日'
	else date_label 
end as date_label1
from data2),
data4 as(select dt,date_label1 from data3)# 表格解释：所有日期的标签（周末/工作日/节假日）
select date_label1,count(1) from data4 group by date_label1;  

# ------------------结论：所有日期中周末有104天，节假日有14天！！！---------------------------


select station_name,sum(output_thing) as sum_num from station_information where hour_at between 6 and 8 and time_class='工作日-早高峰' group by station_name order by sum_num desc;

# ----------------------------------最终结果统计-------------------------------------------
create table vaction_factor as(with
info as ( select time_class,sum(order_num) as time_sum from OD_station group by time_class),
info1 as(select * from info where time_class not in('工作日-低峰','工作日-平峰','工作日-早高峰','工作日-晚高峰')),
info2 as (select time_class,
case 
	when time_class in ('周末—低峰（深夜）','周末—高峰','周末—晚平峰','周末—早平峰') then round(time_sum*(14/104),0)
	else time_sum
end as date_sum
from info1)
select * from info2);

use divvy_analysis;
select * from vaction_factor;
/*- 深夜低峰：周末更高，说明节假日深夜骑行需求没有明显增加。
- 早平峰：节假日明显更高，可能反映节假日起床、外出活动时间更早。
- 高峰：周末反而更高，说明节假日通勤需求减少，即使休闲出行有所增加，也未必能补回来。
- 晚平峰：两者比较接近。
- 因此，节假日对订单结构有影响，但主要集中在早平峰和高峰，并不是所有时段都明显变化。
*/


# ----------------------------------------------------------------------------------------------------------
-- 降水量因素(订单视角)：
use divvy_analysis;
show tables;
-- 按小时程度划分降雨量
select avg(is_rain) from weather_hour; # is_rain:下雨 ，precipitation:降雨量（平均值：0.1368）

/*指标：
（1）根据weather表收集对应每天的订单数量
（2）降雨与否：降雨-（轻度/中度/重度）/未降雨。降雨粒度是一天的降雨量！
（3）核心要点：给每天贴上对应的label(工作日/周末/节假日)+同类型的label和下雨程度必须按照同样的天数比对，否则结果不同！！！
（4）比较时根据对应的label比较！
注意：以weather为基座表，因为每天的降雨情况完全独立，绝对不可以来time_class!!!*/

select * from weather_hour;
# 将所有订单按天进行汇总
with 
data as (select started_at,ended_at,rideable_type,member_casual from ride_trip1),
data1 as (select *,day(started_at) as start_hour,day(ended_at) as end_hour from  data),
data2 as (select * from data1  where day(started_at)!=day(ended_at))
select * from data2;                # 经过计算可知有23926个订单开始day不同于结束day，并且大多分布在凌晨！！！
select count(1) from ride_trip1;     # 总订单数：6380864个 ,“双重订单占比：0.375%”


-- 方案：直接舍去双重天数订单，统一所有订单必须是同一天完成
/*
降水量口径：
- 0 mm：无雨
- 0.1～9.9 mm：小雨
- 10.0～24.9 mm：中雨
- 25.0～49.9 mm：大雨
- ≥50 mm：暴雨*/
with 
data as (select started_at,ended_at,rideable_type,member_casual from ride_trip1),
data1 as (select *,day(started_at) as start_hour,day(ended_at) as end_hour from  data where day(started_at)=day(ended_at)), # 只保留订单时间同一天的订单
data2 as (select rideable_type,member_casual,date(started_at) as date_at from data1),
data3 as (select date_at,count(1) as day_num from data2 group by date_at order by date_at asc),
weather as (select date(w_datetime) W_datetime,precipitation,is_rain from weather_hour),
weather1 as (select w_datetime,sum(precipitation) as sum_precipitation,sum(is_rain) as is_rain from weather group by w_datetime),
weather2 as (select W_datetime,sum_precipitation,
case
  when sum_precipitation = 0 then '无雨'
  when sum_precipitation < 10 then '小雨'
  when sum_precipitation < 25 then '中雨'
  when sum_precipitation < 50 then '大雨'
  else '暴雨'
end as rain_situation
from weather1),
weather3 as(select rain_situation,count(1) from weather2 group by rain_situation),
info as (select d3.date_at,d3.day_num,w2.sum_precipitation,w2.rain_situation from data3 as d3
inner join weather2 as w2
on d3.date_at=w2.W_datetime),
info1 as (select * from info as info
inner join calendar_label as cl
on info.date_at=cl.dt)
select * from data3 limit 100;


select * from weather_information;
# ----------------------------数据分析-----------------------------

# 控制比较天数相同！！！（依据天数小的来算，天数大的取平均值！！！）
-- 工作日比较
with
data as (select * from weather_information where date_label1='工作日'),
data1 as (select rain_situation,count(1) from data group by rain_situation)
select * from data1; # 小雨：122天，无雨：100天，大雨：6天，中雨：19天
-- 周末比较
with
data as (select * from weather_information where date_label1='周末'),
data1 as (select rain_situation,count(1) from data group by rain_situation)
select * from data1; # 小雨：44天，无雨：48天，大雨：5天，中雨：6天，暴雨：1天
-- 节假日比较
with
data as (select * from weather_information where date_label1='节假日'),
data1 as (select rain_situation,count(1) from data group by rain_situation)
select * from data1; # 小雨：7天，无雨：6天，中雨：1天

#---------------------------------------------------------------------------------

# 分析一：工作日+比较小雨和无雨的影响（控制天数等于小的一方）
select rain_situation,sum(day_num) as rain_sum,
case 
	when rain_situation='无雨' then sum(day_num)
	when rain_situation='小雨' then round(sum(day_num)*(100/122),0)
end as rain_sum_great # 控制比较天数相同！！！
from weather_information where date_label1='工作日' group by rain_situation
having rain_situation not in ('大雨','中雨')
order by rain_sum_great desc;

# 分析二：周末+比较小雨和无雨的影响（控制天数等于小的一方）
select rain_situation,sum(day_num) as rain_sum,
case 
	when rain_situation='无雨' then round(sum(day_num)*(44/48),0)
	when rain_situation='小雨' then sum(day_num)
end as rain_sum_great  # 控制比较天数相同！！！
from weather_information where date_label1='周末' group by rain_situation
having rain_situation not in ('大雨','中雨','暴雨')
order by rain_sum_great desc;

# 分析三：节假日+比较小雨和无雨的影响（控制天数等于小的一方）
select rain_situation,sum(day_num) as rain_sum,
case 
	when rain_situation='无雨' then sum(day_num)
	when rain_situation='小雨' then round(sum(day_num)*(6/7),0) 
end as rain_sum_great  # 控制比较天数相同！！！
from weather_information where date_label1='节假日' group by rain_situation
having rain_situation not in ('大雨','中雨','暴雨')
order by rain_sum_great desc;

/*有无下雨综合分析：
（1）工作日：100天结果，无雨：1874782订单量，小雨：1603027订单量。影响单量：271755！！！
（2）周末：44天结果，无雨：813136订单量，小雨：728674订单量。影响单量：84462！！！
（3）节假日：6天结果，无雨：131061订单量，小雨：69491订单量。影响单量：61570！！！
结论：有雨和无雨对订单影响非常显著*/


#---------------------------------------------------------------------------------


# 分析一：工作日+比较小雨和中雨的影响（控制天数等于小的一方）
select rain_situation,sum(day_num) as rain_sum,
case 
	when rain_situation='中雨' then sum(day_num)
	when rain_situation='小雨' then round(sum(day_num)*(19/122),0)
end as rain_sum_great # 控制比较天数相同！！！
from weather_information where date_label1='工作日' group by rain_situation
having rain_situation  in ('小雨','中雨')
order by rain_sum_great desc;

# 分析二：周末+比较小雨和中雨的影响（控制天数等于小的一方）
select rain_situation,sum(day_num) as rain_sum,
case 
	when rain_situation='中雨' then sum(day_num)
	when rain_situation='小雨' then round(sum(day_num)*(6/44),0)
end as rain_sum_great  # 控制比较天数相同！！！
from weather_information where date_label1='周末' group by rain_situation
having rain_situation  in ('小雨','中雨')
order by rain_sum_great desc;

# 分析三：节假日+比较小雨和中雨的影响（控制天数等于小的一方）
select rain_situation,sum(day_num) as rain_sum,
case 
	when rain_situation='中雨' then sum(day_num)
	when rain_situation='小雨' then round(sum(day_num)*(1/7),0) 
end as rain_sum_great  # 控制比较天数相同！！！
from weather_information where date_label1='节假日' group by rain_situation
having rain_situation in ('小雨','中雨')
order by rain_sum_great desc;

/*下雨大小综合分析：
（1）工作日：19天结果，中雨：404795订单量，小雨：304575订单量。影响单量：100220！！！
（2）周末：6天结果，中雨：141934订单量，小雨：99365订单量。影响单量：42569！！！
（3）节假日：1天结果，中雨：2958订单量，小雨：11582订单量。影响单量：8624！！！
结论：中雨和小雨对订单影响呈现不同分布：
周末和工作日降雨量越大反而订单越多。节假日相反，可能是由于参考天数只有1天导致。

*/

#---------------------------------------------------------------------------------
# 分析一：工作日+比较小雨和大雨的影响（控制天数等于小的一方）
select rain_situation,sum(day_num) as rain_sum,
case 
	when rain_situation='大雨' then sum(day_num)
	when rain_situation='小雨' then round(sum(day_num)*(6/122),0)
end as rain_sum_great # 控制比较天数相同！！！
from weather_information where date_label1='工作日' group by rain_situation
having rain_situation  in ('小雨','大雨')
order by rain_sum_great desc;

# 分析二：周末+比较小雨和大雨的影响（控制天数等于小的一方）
select rain_situation,sum(day_num) as rain_sum,
case 
	when rain_situation='大雨' then sum(day_num)
	when rain_situation='小雨' then round(sum(day_num)*(5/44),0)
end as rain_sum_great  # 控制比较天数相同！！！
from weather_information where date_label1='周末' group by rain_situation
having rain_situation  in ('小雨','大雨')
order by rain_sum_great desc;

/*下雨大小综合分析：
（1）工作日：6天结果，大雨：88353订单量，小雨：96182订单量。影响单量：7829！！！
（2）周末：5天结果，大雨：42413订单量，小雨：82804订单量。影响单量：40391！！！
结论：大雨和小雨之间的降水量巨大差异，对工作日和周末的影响相同均为降雨量越大订单量越少，但是周末的影响最明显接近总订单的一半！！！*/







# --------------------------- 各指标解析 ----------------------------------
use divvy_analysis;
show tables;
select * from weather_information limit 100;

/*口径对应：
（1）ride_label2:指标（用户种类+车种类+骑行时间）
（2）ride_trip_label1:指标（订单开始时间标签）
（3）ride_trip_label3:指标（订单结束时间标签）
（4）station_informatin:孤立站点指标（时间段+时间段的标签+站点+站点对应的入站和出站情况）
（5）OD_station:站点之间的潮汐指标（时间段+时间段的标签+订单开始站点+订单结束站点+同类型订单数量）
（6）vaction_factor:节假日影响指标（节假日/周末时间标签+同天数对应口径订单数量）
（7）weather_information:降雨量影响指标（日期+日期标签+降雨量+降雨水平+总订单数）
**/


# Divvy完整项目复盘：
（1）数据来源：Divvy官方开放脱敏真实数据+芝加哥交通局授权+带脏数据+数据体量（638万多条真实的骑行订单数据+12个自然月时间数据+真实天气数据+节假日数据）
（2）业务背景：共享电单车供区失衡识别与调度分析（例如：某些站点瞬间被取空，某些站点过度堆积，无地可放）
（3）数据清洗：根据业务背景，对每个数据表格进行去重，去缺失值，去错误值。
（4）第一步思考大方向：“G+4w法则”
1-G：核心的目标是什么？
2-who：车有什么类型？人有什么类型？
3-when：单车订单的开始是什么时候？结束是什么时候？这笔订单骑了多久？
4-where：订单在进行的过程中会涉及哪些站点？而这些站点又有什么样的分析情况？各站点之间又有什么联系？
5-what：有哪些外部因素可能会影响这个订单？
（5）综合确定七大指标方向：
1-订单分层漏斗分析：不同的人+不同的车+不同的使用时间+分别多少量
2-订单开始时间漏斗分析：时间标签+分别多少量
3-订单结束时间漏斗分析：时间标签+分别多少量
4-站点入出流量分析：时间标签+站点名+入站数量+出站数量
5-站点间OD潮汐分析：时间标签+开始站点+结束站点+对应数量
6-外因节假日因素影响分析：时间类型+对应的数量
7-外因降雨量因素影响分析：日期标签+降雨程度+对应数量
（6）每个指标的口径确定——重点！！！
1-人分为：散客和会员口径
2-车分为：电单车和传统脚踏车
3-骑行时间：免费+付费定义口径
4-开始时间：日期（周末/节假日/工作日）+时间（高峰/平峰/低峰）口径
5-订单角度是否考虑无名站？
6-站点流量：不考虑无名站点+订单结束定义为流入站点+订单开始定义为流出站点
7-站点间潮汐：考虑无名站点+早高峰大量出晚高峰大量入可能为居住区+早高峰大量入晚高峰大量出可能为工作区+早高峰只有入没有出晚高峰大量入大量出可能会旅游景点
8-节假日因素口径：参考的对象是周末和节假日都是休息日+参考天数必须相同因为周末的天数一定比节假日更多
9-降雨角度：按每天计算订单量+定义日期标签+降雨量（大雨/中雨/小雨）口径+相同标签相同天数进行比较
（7）代码实现落地：各种手段…
（8）结果分析：对结果进行适当的检验，防止偏差较大的错误。
（9）可视化：Power BI或者是excel对7个核心指标进行可视化
（10）报告：Read me文档
（11）交付：前端页面交互展示
















