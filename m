From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] livebook: 0.19.11 -> 0.19.12
Date: Wed, 09 Dec 2026 15:54:22 +0000
Message-ID: <599880.c7557031759@nixpkgs.nixlore.dev>
In-Reply-To: <599880@nixpkgs.nixlore.dev>
References: <599880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599880#issuecomment-7557031759
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`2eedb8e`](https://github.com/Defelo/nixpkgs-review-gha/commit/2eedb8e269d32f4cee6ecca3c254f8a25260437a))

Command: `nixpkgs-review pr 599880 -a livebook.tests`
Commit: [`785cf1b716635d51117de25eb514880a15c958a1`](https://github.com/NixOS/nixpkgs/commit/785cf1b716635d51117de25eb514880a15c958a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/785cf1b716635d51117de25eb514880a15c958a1..pull/599880/head))
Merge: [`345d3a92109e4c5d88adb755496689ba6d465331`](https://github.com/NixOS/nixpkgs/commit/345d3a92109e4c5d88adb755496689ba6d465331)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/48337758058/attempts/2

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
- livebook.tests.livebook-service

---
### `aarch64-linux`

  :x: 1 package failed to build:

- livebook.tests.livebook-service

  :white_check_mark: 6 packages built:

- beam27Packages.livebook
- beam28Packages.livebook
- beam29Packages.livebook
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.livebook
