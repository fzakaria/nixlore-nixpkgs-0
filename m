From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mprisence: 1.2.8 -> 1.2.9
Date: Thu, 16 Oct 2025 02:18:14 +0000
Message-ID: <452345.c3408918660@nixpkgs.nixlore.dev>
In-Reply-To: <452345@nixpkgs.nixlore.dev>
References: <452345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452345#issuecomment-3408918660
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452345`
Commit: [`401bb7426e413bfed3c7b8efae5cc20eba542a97`](https://github.com/NixOS/nixpkgs/commit/401bb7426e413bfed3c7b8efae5cc20eba542a97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/401bb7426e413bfed3c7b8efae5cc20eba542a97..pull/452345/head))
Merge: [`10bddcb16a6039c230a34d72c39b1e11071c6eac`](https://github.com/NixOS/nixpkgs/commit/10bddcb16a6039c230a34d72c39b1e11071c6eac)

Logs: https://github.com/ToasterUwU/nixpkgs-review-gha/actions/runs/18547803223

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mprisence
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

  :white_check_mark: 2 packages built:

- mprisence
- tests.devShellTools.unstructuredDerivationInputEnv

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mprisence
- tests.devShellTools.unstructuredDerivationInputEnv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mprisence
- tests.devShellTools.unstructuredDerivationInputEnv
