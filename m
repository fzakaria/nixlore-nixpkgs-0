From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: Enable tests
Date: Thu, 06 Nov 2025 06:27:51 +0000
Message-ID: <458969.c3495295501@nixpkgs.nixlore.dev>
In-Reply-To: <458969@nixpkgs.nixlore.dev>
References: <458969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458969#issuecomment-3495295501
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#458969](https://github.com/NixOS/nixpkgs/pull/458969)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458969`
Commit: [`1b80404731003c35c0fa217f000b0f9fc3e453d6`](https://github.com/NixOS/nixpkgs/commit/1b80404731003c35c0fa217f000b0f9fc3e453d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b80404731003c35c0fa217f000b0f9fc3e453d6..pull/458969/head))
Merge: [`3d951a254c41e40b464d4bf18386fd53ab8c085d`](https://github.com/NixOS/nixpkgs/commit/3d951a254c41e40b464d4bf18386fd53ab8c085d)

Logs: https://github.com/tobim/nixpkgs-review-gha/actions/runs/19126231359

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- logrotate

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- logrotate

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)

  :white_check_mark: 1 package built:

- logrotate

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64

  :white_check_mark: 1 package built:

- logrotate
