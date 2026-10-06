From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncons: 1.9.0 -> 1.10.0
Date: Tue, 06 Oct 2026 06:49:24 +0000
Message-ID: <570653.c6010983726@nixpkgs.nixlore.dev>
In-Reply-To: <570653@nixpkgs.nixlore.dev>
References: <570653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570653#issuecomment-6010983726
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 570653`
Commit: [`21927cf002343a221604b76516474d65a0100126`](https://github.com/NixOS/nixpkgs/commit/21927cf002343a221604b76516474d65a0100126) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21927cf002343a221604b76516474d65a0100126..pull/570653/head))
Merge: [`c689a5b3adaa796a76682278645628f32f193c0f`](https://github.com/NixOS/nixpkgs/commit/c689a5b3adaa796a76682278645628f32f193c0f)

Triggered by @sikmir (688044)
Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/37422402588/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- irods
- irods-icommands
:white_check_mark: 5 packages built:

- bt-migrate
- jsoncons
- kvrocks
- sail-riscv
- prometheus-kvrocks-exporter

---
### `aarch64-linux`
:x: 2 packages failed to build:

- irods
- irods-icommands
:white_check_mark: 5 packages built:

- bt-migrate
- jsoncons
- kvrocks
- sail-riscv
- prometheus-kvrocks-exporter

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- sail-riscv
:white_check_mark: 4 packages built:

- bt-migrate
- jsoncons
- kvrocks
- prometheus-kvrocks-exporter
