From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] boringssl: 0.20251124.0 -> 0.20260211.0
Date: Fri, 13 Mar 2026 19:13:04 +0000
Message-ID: <499602.r3946409700@nixpkgs.nixlore.dev>
In-Reply-To: <499602@nixpkgs.nixlore.dev>
References: <499602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499602#pullrequestreview-3946409700
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499602`
Commit: [`4caca441e8b82c3980456915ba3909bad08ca721`](https://github.com/NixOS/nixpkgs/commit/4caca441e8b82c3980456915ba3909bad08ca721) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4caca441e8b82c3980456915ba3909bad08ca721..pull/499602/head))
Merge: [`11a10ca4cd5d1ad08eeb9b90d022949a00453821`](https://github.com/NixOS/nixpkgs/commit/11a10ca4cd5d1ad08eeb9b90d022949a00453821)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/23064483266

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :white_check_mark: 10 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- janus-gateway
- janus-gateway.dev
- janus-gateway.doc
- janus-gateway.man
- libsignal-ffi
- signal-desktop
- ustreamer

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :white_check_mark: 5 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- libsignal-ffi
- signal-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- mautrix-signal

  :white_check_mark: 5 packages built:

- boringssl
- boringssl.bin
- boringssl.dev
- libsignal-ffi
- signal-desktop

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
