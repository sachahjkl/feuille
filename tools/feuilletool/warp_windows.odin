#+build windows
package feuilletool

import "core:fmt"
import "core:os"
import toolbox "gt:toolbox"

// Copy WARP 1.0.22 (Shader Model 6.9, fetched by tk fetch_d3d12) beside build/test_*.exe so headless GPU tests run on
// machines whose system d3d10warp.dll stops at Shader Model 6.8 (such as GitHub's windows-2025 runners). Release
// archives never ship d3d10warp.dll.
prepare_warp :: proc(p: toolbox.Project) -> bool {
	src := fmt.tprintf("%s/build/d3d10warp.dll", toolbox.toolkit_dir(p))
	dst := "build/d3d10warp.dll"
	_ = os.make_directory_all("build")
	if err := os.copy_file(dst, src); err != nil && !os.exists(dst) {
		fmt.eprintfln("prepare_warp: %s -> %s: %v", src, dst, err)
		return false
	}
	return true
}
