```sql
select
        t1.staff_code,
        t1.staff_name,
        t1.entry_time,
        t1.dimission_time,
        t2.nature_month,
        count(distinct t3.date_value) as should_work_days
    from staff_base as t1 -- 员工入离职时间表
    cross join month_param t2 -- 会计月+月初月末维表
    left join odm_dim_date t3 on t3.nature_month = t2.nature_month 
            and t3.is_week_day = 1
            and t3.date_value >= GREATEST(t2.first_day_in_month, if(t1.entry_time is null, t2.first_day_in_month, t1.entry_time))   -- 区间起始：取【当月第一天、入职日】较大者
            and t3.date_value <= LEAST(t2.last_day_in_month, if(t1.dimission_time is null, t2.last_day_in_month, t1.dimission_time))  -- 区间结束：取【当月最后一天、离职日】较小者
    -- where not (t1.dimission_time < t2.first_day_in_month or t1.entry_time > t2.last_day_in_month)  -- 过滤：员工时段和本月有交集；无交集则不计，后续IFNULL补0
    group by 1,2,3,4,5;
```
