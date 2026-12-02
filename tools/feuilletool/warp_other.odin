#+build !windows
package feuilletool

import toolbox "gt:toolbox"

prepare_warp :: proc(_: toolbox.Project) -> bool { return true }
