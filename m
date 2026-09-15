From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fs: fix build with setuptools 83 and Python 3.14
Date: Tue, 15 Sep 2026 17:49:54 +0000
Message-ID: <562745.c5685214499@nixpkgs.nixlore.dev>
In-Reply-To: <562745@nixpkgs.nixlore.dev>
References: <562745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562745#issuecomment-5685214499
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562745`
Commit: `8e2b6953562cfe53a085f3a309ddb0709c55a4f3`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- openllm
- python313Packages.bentoml
- python314Packages.bentoml

  ✅ 9 packages built:

- python314Packages.fs
- python313Packages.fs
- python313Packages.pyfatfs
- python314Packages.pyfatfs
- python314Packages.fs-s3fs
- python313Packages.fs-s3fs
- python314Packages.gcp-storage-emulator
- python313Packages.gcp-storage-emulator
- unblob
