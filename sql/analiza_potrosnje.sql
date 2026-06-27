
 CREATE VIEW potrosnja AS
select territories.name, territories.region,
 expenses.expense_type, expenses.amount, expenses.date
from expenses
inner join territories
on expenses.territory_id = territories.territory_id;


