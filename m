From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pnpm_12: bump webpki-root-certs to 1.0.10 and rustls-webpki to 0.103.16
Date: Wed, 21 Oct 2026 09:14:00 +0000
Message-ID: <576740.r5597457127@nixpkgs.nixlore.dev>
In-Reply-To: <576740@nixpkgs.nixlore.dev>
References: <576740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576740#pullrequestreview-5597457127
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576740 --tests`
Commit: `71726ace0759c0030a4322ad9324eb043dd76669`

---
### `x86_64-linux`

  ✅ 8 tests built:

- pnpm_12.tests.pnpm.pnpm-empty-lockfile
- pnpm_12.tests.pnpm.pnpm-fixup-state-db
- pnpm_12.tests.version
- pnpm_12.tests.pnpm.pnpm-workspaces.legacy
- pnpm_12.tests.pnpm.pnpm-workspaces.structured
- pnpm_12.tests.pnpm.pnpm_11_v4
- pnpm_12.tests.pnpm.pnpm_11_v3
- umami.tests.umami

  ✅ 4 packages built:

- pnpm_12
- tests.pnpm.pnpm_12_v4 (pnpm_12.tests.pnpm.pnpm_12_v4)
- umami
- zulip

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
