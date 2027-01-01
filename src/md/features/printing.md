# Printing and shutdown on macOS

The print action captures the panel owner generation on the interface thread. The document worker then takes a
snapshot in edit order. The print worker receives only the generation, so cancelling a system close cannot revive
an earlier request. A later action takes the new generation.

The worker owns the page order, marks, title and a reference to the PDF sources. Changing the document does not
change those inputs. The print result crosses a separate gate so a worker that outlives the window cannot post to it.

After the final frame and close decision, close each post queue and retire its panel owner on the interface thread.
Closing the queues releases publishers that are waiting for space. Stop the direct publishers before a shutdown
worker disconnects each closed State and discards its queued replies. Replies that own data carry a loss callback
so discard frees them without running interface code. AppKit stays on the main thread without drawing more frames.

A detached view follows the same sequence after its last frame. Its producers use counted task links, so disconnect
can close that view while the main window and shared workers stay live. The view backend keeps the window until the
worker returns, even if the UI no longer shows the view. The worker waits for the view's font jobs after discard,
so native teardown never has to wait for them. If a worker refuses to start, wake the main loop for another attempt.

Detach file picker persistence before destroying each host. Trame stops its picker watches without joining them on
the interface thread. Finish detached writes on a worker after native teardown, before closing profile stores and
ending the program. If a shutdown worker cannot start, retain the work and any resources that it needs for a retry.

The final close shares one deadline across worker drain, native teardown and storage on all three systems.
The final chore join uses that deadline. If admitted work misses it, Trame exits with status 124 because the
worker still borrows application state. Closing a detached view has its own bounds.
The final worker owns the program session until it closes the log. AppKit does not use that logger during this wait.

PrintCore can stall after the sheet closes. Bound the join at exit, discard queued print work, and retain the pool
and in-flight print data if the join expires. The process does not wait for PrintCore to accept cancellation.

The desktop CI checks the edited snapshot in memory, rejected generations, cancelled closes and deferred teardown.
It also runs the pinned Trame print and shutdown tests. These check the render bands and native event loop without a printer.
