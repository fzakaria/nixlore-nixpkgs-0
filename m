From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Thu, 21 Aug 2025 05:45:13 +0000
Message-ID: <430835.c3209078830@nixpkgs.nixlore.dev>
In-Reply-To: <430835@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#issuecomment-3209078830
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430835 -p sing-box -p nixosTests.sing-box`
Commit: [`5bcb1aca6fbbbc18874f3f0291e06d57310e4889`](https://github.com/NixOS/nixpkgs/commit/5bcb1aca6fbbbc18874f3f0291e06d57310e4889) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bcb1aca6fbbbc18874f3f0291e06d57310e4889..pull/430835/head))
Merge: [`b370d8814c11efde6144f01b02e140b94586bfb8`](https://github.com/NixOS/nixpkgs/commit/b370d8814c11efde6144f01b02e140b94586bfb8)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/17118080780

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.sing-box

  :white_check_mark: 1 package built:

- sing-box

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sing-box

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sing-box
