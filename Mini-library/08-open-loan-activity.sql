select name_of_reader, readers.badge_of_reader, book_name, given_at::date as checkout_date, current_date - given_at::date as days_out from readers
inner join book_logs on readers.badge_of_reader = book_logs.badge_of_reader
inner join books on book_logs.id_book = books.id_book
where accepted_at is null and readers.badge_of_reader != 'BDG-111'
order by days_out desc;
