-- Slack messages whose buttons were removed after the reservation's scheduled end.
CREATE TABLE ended_message_refreshes(reservation_id TEXT NOT NULL,version INTEGER NOT NULL,refreshed_at INTEGER NOT NULL,PRIMARY KEY(reservation_id,version));
-- Where each reminder DM was posted, so its end-now/extend buttons can be removed later.
ALTER TABLE reminder_deliveries ADD COLUMN channel_id TEXT;
ALTER TABLE reminder_deliveries ADD COLUMN message_ts TEXT;
