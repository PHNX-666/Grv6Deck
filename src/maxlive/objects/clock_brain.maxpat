-- OBJECT NAME: clock:brain --
-- PURPOSE: Transforms raw Tempo (CC2) into a precise Grid Pulse.
-- KEY FEATURE: Uses a 'lookahead' buffer to make the UI feel instant.

// ... existing object header ...

[ 1. THE INLET (Raw Tempo) ]
-- Input: Receives the raw MIDI CC 2 or Note value.
-- Logic: We don't just send the note; we send a normalized 0-127 range.
[ctrl:in; midi; on; // Listens for the specific CC from Rekordbox]

[ 2. THE SMOOTHING LAYER (Performance Mode) ]
-- Problem: Raw MIDI has "stickiness" (quantization errors).
-- Solution: We use a 'cycle~' or 'buffer~' to smooth the velocity.
-- This creates that "Seamless" feel where the UI reacts instantly.
[process:smooth; on; // Applies a slight envelope to the trigger]

[ 3. THE GRID GENERATOR (The Engine) ]
-- The core logic. We convert the BPM number into a `metro` pulse.
-- We use a 'div' operator to split the time into 1/16ths, 1/8ths, etc.
[metro:grid; tempo; on; // Fires off the 1/4 note pulse]

[ 4. THE STATE MACHINE (Visual Trigger) ]
-- Instead of just a note, we send text messages like "FAST", "SLOW".
-- This drives your custom `u3d:vector` to scale or morph based on speed.
[state:text; name; on; // Sends "PERF", "IDLE", "CUE"]

// ... rest of patch logic ...

// ... existing output ...