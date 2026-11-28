# Catatan fork OpenCode

Fork ini berbasis **OpenCode v2.4.2** (tag upstream `v2.4.2`) dengan tambahan berikut:

- Agen `otodobot` di `.opencode/agent/otodobot.md` — partner copilot CLI berbahasa Indonesia yang memakai model `opencode/flint-40b-free` dan seluruh tool aktif dengan permission sesuai kebutuhan.
- Pendaftaran agen di `packages/core/src/plugin/agent.ts` dan cakupan test di `packages/core/test/agent.test.ts`.
- Lisensi menyertakan `Copyright (c) 2026 Tom05ivier-commits` sesuai aturan workspace.

## Verifikasi

Dari root repo:

```sh
bun run check
```

Dari `packages/core`:

```sh
bun run script/test.ts test/agent.test.ts
```

## Keterbatasan lingkungan Termux

Suite penuh `packages/core` di lingkungan Termux/android tidak sepenuhnya hijau. Kegagalannya bersifat lingkungan, bukan regresi fork:

- PTY: `librust_pty_arm64.so` tidak dapat di-`dlopen` dari namespace linker Android.
- Watcher: backend watcher tidak didukung, sehingga test reload/config dan subagent idle gagal.
- `flock`: perilaku lock tidak seperti Linux desktop pada direktori `/data/local/tmp`.
- `ShellParse`: test `~root` mengasumsikan `/root`, padahal runner menimpa `HOME` ke direktori sementara.
- Git/snapshot/supervisor: beberapa test timeout karena mesin sangat terbatas.

Tes yang menyangkut perubahan fork (`test/agent.test.ts`) lolos, dan `bun run check` lolos 36/36.

<!-- Copyright (c) 2026 Tom05ivier-commits -->
