From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openmw, mygui, collada-dom: fix darwin build, add maintainer
Date: Tue, 01 Dec 2026 20:11:55 +0000
Message-ID: <596225.c7324233097@nixpkgs.nixlore.dev>
In-Reply-To: <596225@nixpkgs.nixlore.dev>
References: <596225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596225#issuecomment-7324233097
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 596225`
Commit: [`3c4da3e3b9f9927a48ae0b9607f1433ae525bb78`](https://github.com/NixOS/nixpkgs/commit/3c4da3e3b9f9927a48ae0b9607f1433ae525bb78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c4da3e3b9f9927a48ae0b9607f1433ae525bb78..pull/596225/head))
Merge: [`6c82ec5f8e6213a505a797ad7e7437e2a599ab9c`](https://github.com/NixOS/nixpkgs/commit/6c82ec5f8e6213a505a797ad7e7437e2a599ab9c)

Triggered by @iedame (60272)
Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/46724134952/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- portmod
:white_check_mark: 1 package built:

- openmw

---
### `aarch64-linux`
:x: 1 package failed to build:

- portmod
:white_check_mark: 1 package built:

- openmw

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- collada-dom
- mygui
- openmw
