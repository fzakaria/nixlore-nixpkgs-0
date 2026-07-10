From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdfding: 1.9.0 -> 1.10.0
Date: Fri, 10 Jul 2026 03:10:52 +0000
Message-ID: <540184.c4931623670@nixpkgs.nixlore.dev>
In-Reply-To: <540184@nixpkgs.nixlore.dev>
References: <540184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540184#issuecomment-4931623670
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 540184 -p pdfding -p pdfding.passthru.tests.basic -p pdfding.passthru.tests.s3-backups -p pdfding.passthru.tests.postgres`
Commit: [`94634aac97ef3bc15bc9897190bb17882dadabd5`](https://github.com/NixOS/nixpkgs/commit/94634aac97ef3bc15bc9897190bb17882dadabd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94634aac97ef3bc15bc9897190bb17882dadabd5..pull/540184/head))
Merge: [`d8cc9243735eec3e0943f1004d3117679704ea3a`](https://github.com/NixOS/nixpkgs/commit/d8cc9243735eec3e0943f1004d3117679704ea3a)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29065906081/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups

  :white_check_mark: 1 package built:

- pdfding
