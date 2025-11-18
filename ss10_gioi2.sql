create table ss10_gioi2.products (
    id serial primary key ,
    name varchar(100),
    stock int
);

create table ss10_gioi2.orders (
    id serial primary key ,
    product_id int references ss10_gioi2.products(id),
    quantity int
);

INSERT INTO ss10_gioi2.products (name, stock) VALUES
    ('Sản phẩm A', 50),
    ('Sản phẩm B', 30),
    ('Sản phẩm C', 20),
    ('Sản phẩm D', 100),
    ('Sản phẩm E', 75);

create or replace function ss10_gioi2.after_update_stock()
    returns trigger
as
$$
begin
    update ss10_gioi2.products
    set stock = stock - new.quantity
    where id = new.product_id;
    return new;
end;
$$ language plpgsql;

create or replace trigger trg_after_update_stock after insert or update or delete on ss10_gioi2.orders
    for each row execute function ss10_gioi2.after_update_stock();

insert into ss10_gioi2.orders (product_id, quantity)
values (6, 4);
