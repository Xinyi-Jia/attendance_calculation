```sql
with month_param as(
 select
    t1.nature_month,
    t2.date_value as first_day_in_month,
    nvl(t3.date_value,current_date()) as last_day_in_month
    from(select
        distinct
        nature_month
        from dim_date
        where nature_month >= '202611'
    ) t1
    left join dim_date t2 on t1.nature_month = t2.nature_month and t2.is_first_day_in_month = 1
    left join dim_date t3 on t1.nature_month = t3.nature_month and t3.is_last_day_in_month = 1
)
```
