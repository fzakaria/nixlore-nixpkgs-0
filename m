From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: 1.15.1 -> 1.15.2
Date: Sun, 26 Apr 2026 15:24:56 +0000
Message-ID: <513282.c4322356404@nixpkgs.nixlore.dev>
In-Reply-To: <513282@nixpkgs.nixlore.dev>
References: <513282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513282#issuecomment-4322356404
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built this PR on native `aarch64-linux` and it built without any issues. Seems like my GHA run was a bit flaky (wouldn't be the first time).

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513282 -p poco`
Commit: [`d49297937793263f392c1ac693d5b778d0e91300`](https://github.com/NixOS/nixpkgs/commit/d49297937793263f392c1ac693d5b778d0e91300) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d49297937793263f392c1ac693d5b778d0e91300..pull/513282/head))
Merge: [`ebe4149d4c175ddf0f29ca4f8f373a37c6b048a5`](https://github.com/NixOS/nixpkgs/commit/ebe4149d4c175ddf0f29ca4f8f373a37c6b048a5)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/24959477450

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- poco
- poco.dev (poco.dev.dev)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- poco
- poco.dev (poco.dev.dev)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- poco
- poco.dev (poco.dev.dev)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- poco
- poco.dev (poco.dev.dev)
