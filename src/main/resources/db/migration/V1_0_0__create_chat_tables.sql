CREATE TABLE chat_rooms (
    id BIGINT PRIMARY KEY,
    name VARCHAR(100),
    is_group BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE room_participants (
    id SERIAL PRIMARY KEY,
    room_id BIGINT REFERENCES chat_rooms(id),
    user_id INT
);

CREATE TABLE messages (
    id SERIAL PRIMARY KEY,
    room_id BIGINT REFERENCES chat_rooms(id),
    sender_id INT,
    content TEXT
);