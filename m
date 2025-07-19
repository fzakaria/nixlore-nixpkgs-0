From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Sat, 19 Jul 2025 10:57:48 +0000
Message-ID: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is for solving and discussing the recent PNPM build failures with the `ERR_PNPM_NO_OFFLINE_TARBALL` message. It includes packages like `typespec`, `renovate`, `zipline`

Some prior info can be found in these PRs:
- https://github.com/NixOS/nixpkgs/pull/425610
- https://github.com/NixOS/nixpkgs/pull/426407

There is a similar [bug](https://github.com/pnpm/pnpm/issues/5315) that is related to `pnpm deploy`, this issue (should) have nothing to do with that

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426636
