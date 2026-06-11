create database Example01;

create table users (
    id serial unique primary key,
    name varchar(50) not null,
    age int default 18,
    email varchar(100) unique
);

insert into users (id, name, age, email)
values
    (1,'dummy1',17,'dummy1@mail.com'),
    (2,'dummy2',16,'dummy2@mail.com');

insert into users (id,name,email)
values
    (3,'dummy3','dummy3@mail.com');

update users set name = 'john' where id = 2 and email = 'dummy1@gmail.com';

select name,age from users where age > 10 order by name desc;
select count(*) from users;

delete from users where id = 2;

alter table users add constraint check_min_age check (age < 18);

create table posts (
    id serial unique primary key,
    title varchar(50) not null,
    user_id int not null
    -- user_post_id int references users(id)
);

-- ALTER TABLE posts ADD CONSTRAINT user_post_id FOREIGN KEY (user_id) REFERENCES users(id);
ALTER TABLE posts ADD COLUMN user_post_id INT, ADD CONSTRAINT post_uid FOREIGN KEY (user_id) REFERENCES users(id);

SELECT u.name, p.title from users u LEFT JOIN posts p ON u.id = p.user_id WHERE p.user_id NOTNULL;