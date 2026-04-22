--code đã sửa:
select sum(totalSpent)
from (
    select studentId, sum(amount) as totalSpent
    from payments
    group by studentId
    having sum(amount) > 10000000
) as vipStudents;