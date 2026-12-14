with q as (
    select person_name,
           turn,
           sum(weight) over (order by turn) as cumulative_weight
    from queue
)
select person_name from q
where cumulative_weight<=1000
order by cumulative_weight desc
limit 1;