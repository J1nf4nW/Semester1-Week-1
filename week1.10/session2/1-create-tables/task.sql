create table reward(
    tier next
);

create table reward(
    reward_id text primary key,
    name text,
    point_cost real degault 0
    tier text
);

create table reward_transaction(
    reward_id text,
    order_id text,
    point_cost integer,
    primary key(reward_id, order_id),
    foreign key (order_id) references orders (order_id),
    foreign key (rewards_id) references reward(reward_id)
);