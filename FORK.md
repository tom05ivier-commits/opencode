# Catatan fork OpenCode

Fork ini berbasis **OpenCode v2.4.2** (tag upstream `v2.4.2`) dengan tambahan berikut:

- Agen `otodobot` di `.opencode/agent/otodobot.md` — partner copilot CLI berbahasa Indonesia yang memakai model `opencode/flint-40b-free` dan seluruh tool aktif dengan permission sesuai kebutuhan.
- Pendaftaran agen di `packages/core/src/plugin/agent.ts` dan cakupan test di `packages/core/test/agent.test.ts`.
- Lisensi menyertakan `Copyright (c) 2026 Tom05ivier-commits` sesuai aturan workspace.

## Setingan global di perangkat ini

- `~/.config/opencode/agent/otodobot.md`: agen `otodobot` tersedia di semua proyek, memakai `opencode/hy4-flash-free`, dengan akses tool/skill/subagent/websearch.
- `~/.config/opencode/opencode.json`: model default `opencode/hy4-flash-free`, `timezone: Asia/Jakarta`, override capability model Hy4 (tool, reasoning dengan variant `none`–`max`, temperature) dan override agen `otodobot`. File asli dicadangkan sebagai `opencode.json.bak-*`.
- `~/.opencode/bin/opencode-v242`: wrapper untuk menjalankan fork dari source.

## Verifikasi

Dari root repo:

```sh
bun run check
```

Dari `packages/core`:

```sh
bun run script/test.ts test/agent.test.ts
```

## Penyesuaian test untuk lingkungan Termux

Beberapa test upstream mengasumsikan lingkungan Linux desktop. Fork ini membuatnya portabel tanpa mengubah perilaku produk:

- `test/shell-parse.test.ts`: expansi `~root` tidak lagi dibandingkan dengan path `/root` tetap; yang diuji adalah bentuk hasilnya (path absolut berakhir `/secret`, sedangkan `~root` dalam tanda kutip tetap literal).
- `test/util/flock.test.ts` dan `test/util/effect-flock.test.ts`: kasus "unwritable lock root" dilewati bila berjalan sebagai root, karena root mengabaikan bit izin direktori.
- `packages/core/script/test-termux.sh`: runner alternatif yang mengarahkan `TMPDIR` ke filesystem pilihan (`OPENCODE_TEST_TMP_BASE`).

Keterbatasan yang **tidak** diperbaiki dari source karena menyangkut sistem:

- PTY: `librust_pty_arm64.so` tidak dapat di-`dlopen` dari namespace linker Android.
- Watcher: backend watcher tidak didukung di build ini, sehingga test reload/config dan subagent idle gagal.
- Git/snapshot/supervisor: beberapa test timeout karena mesin sangat terbatas.

Tes yang menyangkut perubahan fork (`test/agent.test.ts`) lolos, dan `bun run check` lolos 36/36.

<!-- Copyright (c) 2026 Tom05ivier-commits -->
