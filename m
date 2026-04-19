From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: unbreak darwin build
Date: Sun, 19 Apr 2026 18:09:14 +0000
Message-ID: <511412.c4276506414@nixpkgs.nixlore.dev>
In-Reply-To: <511412@nixpkgs.nixlore.dev>
References: <511412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511412#issuecomment-4276506414
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With sandboxing disabled.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511412`
Commit: [`0ad3795b645932d71e8e0259fe439f079b97d519`](https://github.com/NixOS/nixpkgs/commit/0ad3795b645932d71e8e0259fe439f079b97d519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ad3795b645932d71e8e0259fe439f079b97d519..pull/511412/head))
Merge: [`6f78cf2c48fc83891493607ecf2751db4a8c56ab`](https://github.com/NixOS/nixpkgs/commit/6f78cf2c48fc83891493607ecf2751db4a8c56ab)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24634902428

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped
