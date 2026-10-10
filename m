From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] fetchPnpmDeps: fetch all deps on pnpm 12.7+ -
Date: Sat, 10 Oct 2026 10:17:41 +0000
Message-ID: <572432.c6096487383@nixpkgs.nixlore.dev>
In-Reply-To: <572432@nixpkgs.nixlore.dev>
References: <572432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572432#issuecomment-6096487383
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572432 --additional-package zulip.pnpmDeps --additional-package zulip`
Commit: `da9662826dd4be04c080890e5b50802833d2c853`

---
### `x86_64-linux`

  ✅ 7 packages built:

- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- zulip.pnpmDeps
- zulip

I made sure to rebuild zulip.pnpmDeps manually
