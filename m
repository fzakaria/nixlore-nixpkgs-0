From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oneDNN_2: reintroduce and unbreak, rocmPackages.migraphx: use oneDNN_2
Date: Mon, 06 Oct 2025 03:11:06 +0000
Message-ID: <448964.c3369775003@nixpkgs.nixlore.dev>
In-Reply-To: <448964@nixpkgs.nixlore.dev>
References: <448964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448964#issuecomment-3369775003
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448964`
Commit: [`2b8b70a06925643715f46fdcd12a5b5e2f73114a`](https://github.com/NixOS/nixpkgs/commit/2b8b70a06925643715f46fdcd12a5b5e2f73114a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b8b70a06925643715f46fdcd12a5b5e2f73114a..pull/448964/head))
Merge: [`45e65765f62d31640c77da0969487e464628fec7`](https://github.com/NixOS/nixpkgs/commit/45e65765f62d31640c77da0969487e464628fec7)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18268014471

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
