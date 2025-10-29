From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saga: fix build with cudaSupport
Date: Wed, 29 Oct 2025 23:55:23 +0000
Message-ID: <456840.c3465297472@nixpkgs.nixlore.dev>
In-Reply-To: <456840@nixpkgs.nixlore.dev>
References: <456840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456840#issuecomment-3465297472
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456840 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `8bf33a174a0d5071aae3d85a5281dab7fe910c7e`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- saga

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- saga

---
### `x86_64-darwin`

---
### `aarch64-darwin`
