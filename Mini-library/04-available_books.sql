select book_name,total_quantity, count(event_id) as borrowed_quantity,total_quantity - count(event_id) as available from books 
/*inner join book_logs on readers.badge_of_reader = book_logs.badge_of_reader*/
left join book_logs on book_logs.id_book = books.id_book and badge_of_reader != 'BDG-111' and accepted_at is null
where books.total_quantity > 0
group by book_name, total_quantity
order by available asc, book_name asc;

/* select book_name, total_quantity,  from books
left join book_logs on books.id_book = book_logs.id_book and book_logs.accepted_at is null and badge_of_reader != 'BDG-101'
group by book_name, total_quantity;*/
/*where accepted_at is not null;*/
