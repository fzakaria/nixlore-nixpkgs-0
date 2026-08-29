From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: update darwin 16 patches
Date: Sat, 29 Aug 2026 09:13:20 +0000
Message-ID: <557567.c5461488908@nixpkgs.nixlore.dev>
In-Reply-To: <557567@nixpkgs.nixlore.dev>
References: <557567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557567#issuecomment-5461488908
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557567`
Commit: `633d317403a7989be9d84ba3b36efe2761f5fb49`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tests.cc-wrapper.supported

  :white_check_mark: 5 packages built:

- fastStdenv (gcc16Stdenv)
- gcc16 (gcc_latest)
- gfortran16
- gnat16 (gnat16Packages.gnat)
- tests.cc-wrapper.gccTests.gcc16Stdenv
