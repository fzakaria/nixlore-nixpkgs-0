From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtpms: fix building with `-march=x86-64-v4`
Date: Thu, 11 Jun 2026 03:00:28 +0000
Message-ID: <530222.c4676784965@nixpkgs.nixlore.dev>
In-Reply-To: <530222@nixpkgs.nixlore.dev>
References: <530222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530222#issuecomment-4676784965
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 530222`
Commit: [`972ffeccf531af0017aff7b20b5a88d28611ef47`](https://github.com/NixOS/nixpkgs/commit/972ffeccf531af0017aff7b20b5a88d28611ef47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/972ffeccf531af0017aff7b20b5a88d28611ef47..pull/530222/head))
Merge: [`2cd1299728f5cff213fbc84904fd6af1d6aa35d3`](https://github.com/NixOS/nixpkgs/commit/2cd1299728f5cff213fbc84904fd6af1d6aa35d3)

Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/27318786985/attempts/2

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- libtpms
- quickemu
- strongswanTPM
- swtpm
- tpm2-totp
- tpm2-tss
