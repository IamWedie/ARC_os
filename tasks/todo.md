# TODO

## M0 - Baseline and housekeeping
- [x] GUI design doc (`docs/specs/gui-desktop-design.md`)
- [x] 24-month roadmap (`docs/specs/arc-os-24-month-roadmap.md`) linked from README
- [x] `tasks/hardware-log.md` and `tasks/risk-log.md` created
- [x] ADR-007 display path recorded (`docs/decisions/ADR-007-display-path.md`)
- [x] Toolchain versions recorded in README (Zig/QEMU/Python/objcopy)
- [x] Build/test scripts auto-detect local WinGet/MSYS toolchain (Windows)
- [x] `tests/run_all.bat` green on this machine
- [ ] Push milestone branch to GitHub (blocked: no GitHub credentials in this session)

## M1 - 1080p framebuffer, font, double buffering (done)
- [x] M1 design note + DISPI/MMIO spike confirmation (ADR-007, risk-log)
- [x] Step 1: gfx_init max-res detect/readback, 1920x1080x32 request, fallbacks
- [x] Step 2: QEMU args `-vga none -device bochs-display,vgamem=67108864` (MMIO BAR2 fallback)
- [x] Step 3: RAM back buffer from PMM
- [x] Step 4: gfx_present dirty-rect copy + merge (host-testable)
- [x] Step 5: OFL Inter pre-rasterized font (12/14/18/24), coverage alpha blend
- [x] Step 6: premultiplied-alpha blend/fill primitives (scalar)
- [x] Step 7: 60 Hz LAPIC frame pacer, skip clean frames
- [x] Host tests: tests/test_gfx.c suite 12
- [x] QEMU gate: tests/boot_test_gui.py screendump pixel assertions
- [x] All gates green, commit, review, merge/tag

## M2 - Mouse, compositor, windows, dock, menu bar (done)
- [x] Step 1: PS/2 mouse driver (IRQ12, 3-byte packets, clamp, accel) + host tests
- [x] Step 2: compositor core (16 windows, Z-order, premul blend, damage, hit-test)
- [x] Step 3: basic visual layer (rounded corners, title bar, traffic lights)
- [x] Step 4: menu bar (translucent, 28 px, logo/app name/clock)
- [x] Step 5: dock (centered pill, hover magnification, running indicator)
- [x] Step 6: animations (ease-out/spring open/close/minimize)
- [x] Step 7: built-in apps (About, Notes, Files, System Monitor)
- [x] Step 8: keyboard routing (focused text field gets keys, else shell)
- [x] Host tests: tests/test_gui.c suite 13 extended
- [x] QEMU gate: tests/boot_test_gui.py desktop screendump assertions
- [x] M2 interaction gate: mouse move/click/window appear/drag/close/dock hover
- [x] All M2 gates green, commit, review, merge/tag

## M3 - Real-hardware boot path (done, QEMU gates green)
- [x] Step 1: MB2 spike in QEMU (framebuffer tag type 8)
- [x] Step 2: Add Multiboot2 header + boot-info parser; keep Multiboot1 path working
- [x] Step 3: display backend selection (`boot_fb`/`bochs_dispi`)
- [x] Step 4: `tools/make_usb_image.py` builds bootable GRUB+kernel USB/ISO image
- [x] Step 5: On-screen early debug log region + panic screen
- [x] Step 6: Harden PMM/memory-map parsing for real firmware maps
- [x] Step 7: Real-hardware checklist/log in `tasks/hardware-log.md` (execution deferred: no physical hardware)
- [x] Host tests: MB2 parser/memory-map normalization hardening (`tests/test_bootinfo.c`)
- [x] QEMU gate: `tests/boot_test_mb2.bat` / `tests/boot_test_mb2.py`
- [x] Existing gates green: run_tests, build --quiet NO-SSE, run_all, boot_test_gui/fork/exec/mb2

## M4 - Persistent storage (next)
- [ ] PCI enumeration module (`kernel/pci.c`)
- [ ] Block layer (`kernel/blockdev.c`) + cache
- [ ] Wrap ATA PIO driver in block interface
- [ ] AHCI driver (`kernel/ahci.c`)
- [ ] Partition tables: MBR/GPT parsing
- [ ] FAT32 read/write/LFN/directories
- [ ] VFS layer (mount/path resolution/fd integration)
- [ ] New syscalls (17+): `SYS_STAT`, `SYS_READDIR`, `SYS_MKDIR`, `SYS_UNLINK`, `SYS_MOUNT`
- [ ] Host tests + QEMU gate for persistent disk image

## M5 - Real userspace: ELF, syscall ABI, libc
- [ ] ELF64 loader from VFS
- [ ] Syscall ABI doc + stable numbering (append-only after 1-16)
- [ ] Minimal libc + userland build
- [ ] Run real ELF apps from disk

## M6 - Userspace GUI
- [ ] Window/event syscalls
- [ ] Userspace window apps
- [ ] Event queue/input routing

## M7 - Desktop session
- [ ] Settings/session state
- [ ] App launcher / desktop polish

## M8 - USB (xHCI) keyboard/mouse (stretch)
## M9 - Networking (stretch)
## M10 - SMP and SIMD (stretch)
## M11 - Hardening and performance
## M12 - Release, docs, demo, report
