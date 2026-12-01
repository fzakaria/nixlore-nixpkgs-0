From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: unbreak packages on darwin (2/8)
Date: Tue, 01 Dec 2026 10:21:08 +0000
Message-ID: <596030.c7308055150@nixpkgs.nixlore.dev>
In-Reply-To: <596030@nixpkgs.nixlore.dev>
References: <596030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596030#issuecomment-7308055150
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596030 -p apacheHttpdPackages.mod_python -p nginxModules.zip -p chickenPackages_5.chickenEggs.glut -p chickenPackages_5.chickenEggs.opengl -p chickenPackages_5.chickenEggs.stty -p octavePackages.strings -p perlPackages.ImagePNGLibpng -p perlPackages.WWWMechanizeCGI -p rubyPackages.ovirt-engine-sdk -p tclPackages.rl_json`
Commit: [`9db164b4e1476d407c1380d427ba4bc6a660e084`](https://github.com/NixOS/nixpkgs/commit/9db164b4e1476d407c1380d427ba4bc6a660e084) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9db164b4e1476d407c1380d427ba4bc6a660e084..pull/596030/head))
Merge: [`a853e18386b8d9c133f492373495a29a47002e96`](https://github.com/NixOS/nixpkgs/commit/a853e18386b8d9c133f492373495a29a47002e96)

Triggered by @DaVinci42 (4347318)
Logs: https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/46616840781/attempts/3

---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- chickenPackages_5.chickenEggs.opengl
- chickenPackages_5.chickenEggs.stty
- nginxModules.zip
- chickenPackages_5.chickenEggs.glut
- perlPackages.ImagePNGLibpng
- perlPackages.WWWMechanizeCGI
- rubyPackages.ovirt-engine-sdk
- apacheHttpdPackages.mod_python
- octavePackages.strings
- tclPackages.rl_json

---
### `aarch64-linux`
:white_check_mark: 10 packages built:

- chickenPackages_5.chickenEggs.opengl
- chickenPackages_5.chickenEggs.stty
- nginxModules.zip
- chickenPackages_5.chickenEggs.glut
- perlPackages.ImagePNGLibpng
- perlPackages.WWWMechanizeCGI
- rubyPackages.ovirt-engine-sdk
- apacheHttpdPackages.mod_python
- octavePackages.strings
- tclPackages.rl_json

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 10 packages built:

- apacheHttpdPackages.mod_python
- chickenPackages_5.chickenEggs.glut
- chickenPackages_5.chickenEggs.opengl
- chickenPackages_5.chickenEggs.stty
- nginxModules.zip
- octavePackages.strings
- perlPackages.ImagePNGLibpng
- perlPackages.WWWMechanizeCGI
- rubyPackages.ovirt-engine-sdk
- tclPackages.rl_json
