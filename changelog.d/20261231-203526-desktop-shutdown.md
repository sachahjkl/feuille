type: Fixed

**Close after the last window**: Finish pending saves and release background work even after the last window closes.
When you quit, the app takes all windows and native dialogs off the screen before it waits for background work.
The shutdown time limit also covers native window destruction.
If both shutdown workers are temporarily unavailable, each gets a retry within the same time limit.
