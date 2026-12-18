select date_trunc('month', given_at)::date as month, count(distinct given_at) as total_borrows from book_logs
where badge_of_reader not in ('BDG-108', 'BDG-111')
group by month
order by month asc;
