From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dep-scan: 6.3.0 -> 6.3.1
Date: Thu, 12 Nov 2026 08:02:24 +0000
Message-ID: <585383.c6818168856@nixpkgs.nixlore.dev>
In-Reply-To: <585383@nixpkgs.nixlore.dev>
References: <585383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585383#issuecomment-6818168856
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 585383 -a dep-scan.tests`
Commit: [`53505764cab57feb9fbc5099c3dd85fc79bb7b83`](https://github.com/NixOS/nixpkgs/commit/53505764cab57feb9fbc5099c3dd85fc79bb7b83) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53505764cab57feb9fbc5099c3dd85fc79bb7b83..pull/585383/head))
Merge: [`263630cb7ef8260ed7c517f777cd1e1d4b45689c`](https://github.com/NixOS/nixpkgs/commit/263630cb7ef8260ed7c517f777cd1e1d4b45689c)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/43179066907/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dep-scan.tests.dep-scan

  :white_check_mark: 9 packages built:

- dep-scan
- python313Packages.ds-analysis-lib
- python313Packages.ds-reporting-lib
- python313Packages.ds-server-lib
- python313Packages.ds-xbom-lib
- python314Packages.ds-analysis-lib
- python314Packages.ds-reporting-lib
- python314Packages.ds-server-lib
- python314Packages.ds-xbom-lib

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dep-scan.tests.dep-scan

  :white_check_mark: 9 packages built:

- dep-scan
- python313Packages.ds-analysis-lib
- python313Packages.ds-reporting-lib
- python313Packages.ds-server-lib
- python313Packages.ds-xbom-lib
- python314Packages.ds-analysis-lib
- python314Packages.ds-reporting-lib
- python314Packages.ds-server-lib
- python314Packages.ds-xbom-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- dep-scan
- python313Packages.ds-analysis-lib
- python313Packages.ds-reporting-lib
- python313Packages.ds-server-lib
- python313Packages.ds-xbom-lib
- python314Packages.ds-analysis-lib
- python314Packages.ds-reporting-lib
- python314Packages.ds-server-lib
- python314Packages.ds-xbom-lib
