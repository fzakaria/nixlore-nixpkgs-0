From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: correct timeout logic
Date: Mon, 01 Jun 2026 03:37:55 +0000
Message-ID: <523423.c4589328180@nixpkgs.nixlore.dev>
In-Reply-To: <523423@nixpkgs.nixlore.dev>
References: <523423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523423#issuecomment-4589328180
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523423 -p limine -p limine.passthru.tests`
Commit: [`c982604bb865a0dbcd72eb170f484f8d292cd1e6`](https://github.com/NixOS/nixpkgs/commit/c982604bb865a0dbcd72eb170f484f8d292cd1e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c982604bb865a0dbcd72eb170f484f8d292cd1e6..pull/523423/head))
Merge: [`b482eef6ae46edd6f5d3abc779e1cc8bf7899f9a`](https://github.com/NixOS/nixpkgs/commit/b482eef6ae46edd6f5d3abc779e1cc8bf7899f9a)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/26733645965

---
### `x86_64-linux`

  :x: 1 package failed to build:

- limine

  :white_check_mark: 6 packages built:

- limine.passthru.tests.bios
- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

---
### `aarch64-linux`

  :x: 1 package failed to build:

- limine

  :white_check_mark: 5 packages built:

- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi
