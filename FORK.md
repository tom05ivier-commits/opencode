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

<!-- Copyright (c) 2026 Tom05ivier-commits -->
