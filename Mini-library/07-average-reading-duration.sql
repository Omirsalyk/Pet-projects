select name_of_reader, round(avg(accepted_at::date - given_at::date), 1) as avg_days from readers
inner join book_logs on readers.badge_of_reader = book_logs.badge_of_reader
where accepted_at is not null
group by name_of_reader;