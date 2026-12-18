select book_name,total_quantity, count(distinct given_at) as total_borrows, round(count(given_at) * 1.0 / books.total_quantity, 2) as borrows_per_copy from books
left join book_logs on book_logs.id_book = books.id_book and badge_of_reader not in ('BDG-111', 'BDG-108')
where books.total_quantity > 0
group by book_name, total_quantity
order by total_borrows desc, book_name asc;