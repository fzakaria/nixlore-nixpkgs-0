From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: fix build with boost 1.89
Date: Sat, 28 Feb 2026 14:41:52 +0000
Message-ID: <495172.c3977255246@nixpkgs.nixlore.dev>
In-Reply-To: <495172@nixpkgs.nixlore.dev>
References: <495172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495172#issuecomment-3977255246
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495172`
Commit: [`422797b55cb18e9f60c0c74a42c124d72bf66b45`](https://github.com/NixOS/nixpkgs/commit/422797b55cb18e9f60c0c74a42c124d72bf66b45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/422797b55cb18e9f60c0c74a42c124d72bf66b45..pull/495172/head))
Merge: [`0a970f77ff26606025cca41111d76ed8f5d0873c`](https://github.com/NixOS/nixpkgs/commit/0a970f77ff26606025cca41111d76ed8f5d0873c)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/22521619677

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rtabmap

  :white_check_mark: 2 packages built:

- cloudcompare
- pcl

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rtabmap

  :white_check_mark: 2 packages built:

- cloudcompare
- pcl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pcl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pcl
