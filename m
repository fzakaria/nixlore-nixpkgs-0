From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.snakemake: update dependencies to what upstream uses
Date: Fri, 28 Aug 2026 21:04:08 +0000
Message-ID: <557487.c5457738136@nixpkgs.nixlore.dev>
In-Reply-To: <557487@nixpkgs.nixlore.dev>
References: <557487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557487#issuecomment-5457738136
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 557487`
Commit: [`9810b684ef3ff9bc12a18ff60b31ff7de2ddda06`](https://github.com/NixOS/nixpkgs/commit/9810b684ef3ff9bc12a18ff60b31ff7de2ddda06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9810b684ef3ff9bc12a18ff60b31ff7de2ddda06..pull/557487/head))
Merge: [`578542f2d21f0139479d8a318ee03ce17e584f88`](https://github.com/NixOS/nixpkgs/commit/578542f2d21f0139479d8a318ee03ce17e584f88)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/33210416896/attempts/1

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-xrootd
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-xrootd

  :white_check_mark: 23 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-interface-common
- python313Packages.snakemake-interface-executor-plugins
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-report-plugins
- python313Packages.snakemake-interface-scheduler-plugins
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- snakemake

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-xrootd
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-xrootd

  :white_check_mark: 23 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-interface-common
- python313Packages.snakemake-interface-executor-plugins
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-report-plugins
- python313Packages.snakemake-interface-scheduler-plugins
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- snakemake

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-xrootd
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-xrootd

  :white_check_mark: 23 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-interface-common
- python313Packages.snakemake-interface-executor-plugins
- python313Packages.snakemake-interface-logger-plugins
- python313Packages.snakemake-interface-report-plugins
- python313Packages.snakemake-interface-scheduler-plugins
- python313Packages.snakemake-interface-storage-plugins
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-interface-common
- python314Packages.snakemake-interface-executor-plugins
- python314Packages.snakemake-interface-logger-plugins
- python314Packages.snakemake-interface-report-plugins
- python314Packages.snakemake-interface-scheduler-plugins
- python314Packages.snakemake-interface-storage-plugins
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- snakemake
