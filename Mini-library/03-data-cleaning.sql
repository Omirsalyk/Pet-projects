/*- Updating and cleaning readers table-*/
/*update readers 
set name_of_reader = trim(lower(name_of_reader));

update readers
set badge_of_reader = 'BDG-104'
where id = 4; 

update readers 
set badge_of_reader = trim(upper(badge_of_reader));

select * from readers
order by id asc;*/
/*Updating and cleaning books table*/
/*
delete from books where total_quantity = 0;

update books
set book_name = trim(
    regexp_replace(
        regexp_replace(
            regexp_replace(book_name, '([a-z])([A-Z])', '\1 \2', 'g'),
            ',([^ ])', ', \1', 'g'
        ),
        '\s+', ' ', 'g'
    )
);

update books
set book_name = replace(book_name, 'Crimeand', 'Crime and')
where book_name like '%Crimeand%';

update books
set book_name = 'The Hobbit (Illustrated)'
where id_book = 2;

select * from books;*/
