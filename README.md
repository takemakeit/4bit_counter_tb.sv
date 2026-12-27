# 4-bit Up/Down Counter Verification (`4bit_counter_tb.sv`)

Layered SystemVerilog testbench for a 4-bit up/down counter.

## Repository Layout
- `rtl/` — 4-bit up/down counter RTL (active-high `rst`, `load`, `up_down`, `data_in`, `count`).
- `sub/env/counter_env.sv` — `count_env` wiring generator, driver, monitors, reference model, and scoreboard via mailboxes and `count_inte` modports.
- `sub/env/count_gen.sv` — `count_gen` transaction generator (`resetn`, `trans_id`).
- `sub/env_lib.sv` — Library/include wrapper for the environment and interface.
- `test/test.sv` — `test` class wrapping `count_env` (`build()` and `run()`).

## Simulation Flow
1. Construct `test` with `DRV_MP`, `WR_MON_MP`, and `RD_MON_MP` virtual interfaces.
2. Call `build()` (which calls `env_h.build()`).
3. Call `run()` (`reset_duv()` -> `start()` -> `stop()` -> `sb_h.report()`).
