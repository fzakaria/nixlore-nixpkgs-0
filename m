From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ida-domain: 0.5.0 -> 0.5.1, python3Packages.ida-hcli: 0.18.5 -> 0.21.0
Date: Wed, 16 Sep 2026 05:06:41 +0000
Message-ID: <560048.c5692334335@nixpkgs.nixlore.dev>
In-Reply-To: <560048@nixpkgs.nixlore.dev>
References: <560048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560048#issuecomment-5692334335
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 560048`
Commit: [`3796fb3c02ac7c4855fd5bfef9e7e145df150d74`](https://github.com/NixOS/nixpkgs/commit/3796fb3c02ac7c4855fd5bfef9e7e145df150d74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3796fb3c02ac7c4855fd5bfef9e7e145df150d74..pull/560048/head))
Merge: [`4f0c48236b3f5774a96ac612435b61dc3494fccd`](https://github.com/NixOS/nixpkgs/commit/4f0c48236b3f5774a96ac612435b61dc3494fccd)

Triggered by @stefanboca (45266795)
Logs: https://github.com/stefanboca/nixpkgs-review-gha/actions/runs/35056624080/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.capa
- python314Packages.capa
:white_check_mark: 8 packages built:

- hcli
- python313Packages.ida-domain
- python313Packages.ida-hcli
- python313Packages.ida-settings
- capa
- python314Packages.ida-domain
- python314Packages.ida-hcli
- python314Packages.ida-settings

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python314Packages.capa
- python313Packages.capa
:white_check_mark: 8 packages built:

- hcli
- python313Packages.ida-domain
- python313Packages.ida-hcli
- python313Packages.ida-settings
- python314Packages.ida-domain
- python314Packages.ida-hcli
- python314Packages.ida-settings
- capa

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)
:x: 2 packages failed to build:

- python313Packages.capa
- python314Packages.capa
:white_check_mark: 8 packages built:

- capa
- hcli
- python313Packages.ida-domain
- python313Packages.ida-hcli
- python313Packages.ida-settings
- python314Packages.ida-domain
- python314Packages.ida-hcli
- python314Packages.ida-settings
