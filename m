From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] firewalld: remove -gui only files
Date: Sat, 11 Jul 2026 11:30:03 +0000
Message-ID: <532995.c4945288388@nixpkgs.nixlore.dev>
In-Reply-To: <532995@nixpkgs.nixlore.dev>
References: <532995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532995#issuecomment-4945288388
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 532995 -p firewalld -p firewalld-gui -p firewalld.tests`
Commit: [`5701c8c01e4893a17dcef2af0ed9a18cc7868532`](https://github.com/NixOS/nixpkgs/commit/5701c8c01e4893a17dcef2af0ed9a18cc7868532) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5701c8c01e4893a17dcef2af0ed9a18cc7868532..pull/532995/head))
Merge: [`a3456c22baed35321e65b20b38fd325525b13348`](https://github.com/NixOS/nixpkgs/commit/a3456c22baed35321e65b20b38fd325525b13348)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/29150944084/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- firewalld
- firewalld-gui
- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld

---
### `aarch64-linux`
:x: 2 packages failed to build:

- firewalld.tests.firewall-firewalld
- firewalld.tests.firewalld
:white_check_mark: 2 packages built:

- firewalld
- firewalld-gui
