From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: 3.4.1 -> 3.4.2, use jdk21
Date: Tue, 16 Sep 2025 10:11:22 +0000
Message-ID: <442660.c3297402602@nixpkgs.nixlore.dev>
In-Reply-To: <442660@nixpkgs.nixlore.dev>
References: <442660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442660#issuecomment-3297402602
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442660`
Commit: [`24ac375e0c6d98a6ce6e23b5b848a391059c7a39`](https://github.com/NixOS/nixpkgs/commit/24ac375e0c6d98a6ce6e23b5b848a391059c7a39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24ac375e0c6d98a6ce6e23b5b848a391059c7a39..pull/442660/head))
Merge: [`94000110349e307c378544f381117551c9463d02`](https://github.com/NixOS/nixpkgs/commit/94000110349e307c378544f381117551c9463d02)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17762072391

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- hadoop (hadoop3, hadoop_3_4)
- pig
- python312Packages.dask-yarn
- python312Packages.dask-yarn.dist
- python312Packages.skein
- python312Packages.skein.dist
- python313Packages.dask-yarn
- python313Packages.dask-yarn.dist
- python313Packages.skein
- python313Packages.skein.dist
- spark (spark3, spark_3_5)
- spark_3_4

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- hadoop (hadoop3, hadoop_3_4)
- pig
- python312Packages.dask-yarn
- python312Packages.dask-yarn.dist
- python312Packages.skein
- python312Packages.skein.dist
- python313Packages.dask-yarn
- python313Packages.dask-yarn.dist
- python313Packages.skein
- python313Packages.skein.dist
- spark (spark3, spark_3_5)
- spark_3_4

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- hadoop (hadoop3, hadoop_3_4)
- python312Packages.dask-yarn
- python312Packages.dask-yarn.dist
- python312Packages.skein
- python312Packages.skein.dist
- python313Packages.dask-yarn
- python313Packages.dask-yarn.dist
- python313Packages.skein
- python313Packages.skein.dist
- spark (spark3, spark_3_5)
- spark_3_4

---
### `aarch64-darwin` (sandbox = true)

  :x: 11 packages failed to build:

- hadoop (hadoop3, hadoop_3_4)
- python312Packages.dask-yarn
- python312Packages.dask-yarn.dist
- python312Packages.skein
- python312Packages.skein.dist
- python313Packages.dask-yarn
- python313Packages.dask-yarn.dist
- python313Packages.skein
- python313Packages.skein.dist
- spark (spark3, spark_3_5)
- spark_3_4
