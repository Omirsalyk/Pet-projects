select name_of_reader, count(distinct given_at) as total_borrows from readers
left join book_logs on book_logs.badge_of_reader = readers.badge_of_reader 
where readers.badge_of_reader not in ('BDG-111', 'BDG-108')
group by name_of_reader
order by total_borrows desc, name_of_reader asc;
