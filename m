From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] matrix-authentication-service: 1.3.0 -> 1.4.1
Date: Thu, 16 Oct 2025 22:15:35 +0000
Message-ID: <452695.c3413034272@nixpkgs.nixlore.dev>
In-Reply-To: <452695@nixpkgs.nixlore.dev>
References: <452695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452695#issuecomment-3413034272
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452695`
Commit: [`9f6531df6980e8a9d86b97c4aa6bf8174896ae7f`](https://github.com/NixOS/nixpkgs/commit/9f6531df6980e8a9d86b97c4aa6bf8174896ae7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f6531df6980e8a9d86b97c4aa6bf8174896ae7f..pull/452695/head))
Merge: [`294e7219e817ea90138ba8d873bbb8b287958359`](https://github.com/NixOS/nixpkgs/commit/294e7219e817ea90138ba8d873bbb8b287958359)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/18575662600

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- matrix-authentication-service
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- matrix-authentication-service
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- matrix-authentication-service

  :white_check_mark: 1 package built:

- tests.devShellTools.unstructuredDerivationInputEnv

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- matrix-authentication-service

  :white_check_mark: 1 package built:

- tests.devShellTools.unstructuredDerivationInputEnv
