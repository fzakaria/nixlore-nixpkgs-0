From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: replace os.system with subprocess.run
Date: Mon, 13 Jul 2026 12:34:00 +0000
Message-ID: <541270.c4957984121@nixpkgs.nixlore.dev>
In-Reply-To: <541270@nixpkgs.nixlore.dev>
References: <541270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541270#issuecomment-4957984121
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 541270 -p nixosTests.limine --build-args "-j 1"`
Commit: [`4abe0c81a77a07d8bb6f20ef8c6653334ea07548`](https://github.com/NixOS/nixpkgs/commit/4abe0c81a77a07d8bb6f20ef8c6653334ea07548) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4abe0c81a77a07d8bb6f20ef8c6653334ea07548..pull/541270/head))
Merge: [`474126969e46f7960be26ae42ff2da74278e7c5b`](https://github.com/NixOS/nixpkgs/commit/474126969e46f7960be26ae42ff2da74278e7c5b)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29249715077/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 7 tests built:

- nixosTests.limine.additionalFiles
- nixosTests.limine.bios
- nixosTests.limine.checksum
- nixosTests.limine.distroName
- nixosTests.limine.secureBoot
- nixosTests.limine.specialisations
- nixosTests.limine.uefi
