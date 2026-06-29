INSERT INTO chat_rooms (id, name, is_group, created_at)
VALUES
  (101, 'GCash General Chat', true, NOW()),
  (102, 'Direct Message: Lucas & Khanh', false, NOW())
ON CONFLICT (id) DO NOTHING;

INSERT INTO room_participants (room_id, user_id)
VALUES
  (101, 1),
  (101, 2),
  (102, 1),
  (102, 2);

INSERT INTO messages (id, room_id, sender_id, content)
VALUES
  (1, 101, 1, 'Welcome to the real-time chat platform project!'),
  (2, 101, 2, 'Thanks Lucas, local environment is up and running.')
ON CONFLICT (id) DO NOTHING;