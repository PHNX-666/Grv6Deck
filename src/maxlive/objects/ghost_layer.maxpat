-- OBJECT NAME: ghost:layer --
-- PURPOSE: Creates a 30ms "Parallel" audio layer for seamless switching.
-- KEY FEATURE: Uses a 'lookahead' buffer to blend the 'Now' with the 'Next'.

// ... existing object header ...

[ 1. THE SPLITTER (The Abstraction) ]
-- Problem: How do you route one audio signal to two places without losing dynamics?
-- Solution: We split the signal into the "Main" and the "Ghost" using a gain curve.
[split; stereo; on; // Splits the incoming sample stream]

[ 2. THE LOOKAHEAD BUFFER (The Engine) ]
-- This is the "Performance Mode" for audio.
-- We buffer the incoming signal