# The Tower of Druaga on the FES DE25

This experimental MiSTer port uses the FES DE25 shell.
The `master` branch mirrors [upstream](https://github.com/MiSTer-devel/Arcade-Druaga_MiSTer).
Port changes live on `fes`.

Launch with the game's MRA and your own matching MAME set.
High scores are not saved.

## Changes from upstream

- The top uses `sys/emu_ports.vh` from the shell, declares nets before
  use in Quartus Pro and accepts downloads without wait states.
- Inferred 2048 × 8 CPU and video RAM and 512 × 4 sprite line RAM
  preserve registered read timing. The build excludes the original
  Cyclone V memory IP.
- The three I/O mode includes are listed in the licence scan. The
  credit reset uses the same blocking assignment as the mode handlers.
- The shell reads the board's clockwise rotation from `screen_rotate`.
