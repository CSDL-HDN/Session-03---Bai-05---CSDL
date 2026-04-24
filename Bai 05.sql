create database cartDB;
use cartDB;
create table cart_items(
	CartItemID int primary key auto_increment,
    UserID int ,
    ProductID int,
    unique (userID, productID),
    Quantity int,
    AddedDate datetime default current_timestamp
) engine = innodb default charset=utf8mb4;

Insert into cart_items (UserID, productID, quantity) 
values (3,2,1)
on duplicate key update quantity = quantity +1 
-- có ý nghĩa sẽ insert nếu quantity chưa có và update nếu thêm vào/bớt ra
;


select ProductID, quantity, AddedDate
from cart_items 
where UserID = 3;

update cart_items
set quantity =5 where UserID =3 and productID = 2 and 5 > 0;
-- Điều kiện cuối là để đảm bảo số lượng không âm, có thể sau này học thì 5 sẽ thay thế bằng một biến, lúc đó nhìn code sẽ hiểu hơn
-- Khi thêm mặt hàng vô đã có sẵn trong giỏ hàng thì sẽ là update chứ không insert
delete from cart_items 
where ProductId=2 and userID =3;