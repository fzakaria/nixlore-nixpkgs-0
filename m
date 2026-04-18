From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boringssl: 0.20260327.0 -> 0.20260413.0
Date: Sat, 18 Apr 2026 15:47:36 +0000
Message-ID: <510828.r4134635958@nixpkgs.nixlore.dev>
In-Reply-To: <510828@nixpkgs.nixlore.dev>
References: <510828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510828#pullrequestreview-4134635958
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes! LGTM. All build outputs look good.
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510828`
Commit: [`3c6388f43c1644d02ab5eb44831c61d94772ff74`](https://github.com/NixOS/nixpkgs/commit/3c6388f43c1644d02ab5eb44831c61d94772ff74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c6388f43c1644d02ab5eb44831c61d94772ff74..pull/510828/head))
Merge: [`c8dbb0b5a3651b4670899bce5630021d389e5d0a`](https://github.com/NixOS/nixpkgs/commit/c8dbb0b5a3651b4670899bce5630021d389e5d0a)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24607151025

---
### `x86_64-linux`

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
