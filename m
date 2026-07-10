From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] pdfding: 1.9.0 -> 1.10.0
Date: Fri, 10 Jul 2026 17:28:52 +0000
Message-ID: <540436.c4937870849@nixpkgs.nixlore.dev>
In-Reply-To: <540436@nixpkgs.nixlore.dev>
References: <540436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540436#issuecomment-4937870849
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 540436 -p pdfding -p pdfding.passthru.tests.basic -p pdfding.passthru.tests.s3-backups -p pdfding.passthru.tests.postgres`
Commit: [`c8b934ca9824cc2931a24ccf748c3eaff58a951c`](https://github.com/NixOS/nixpkgs/commit/c8b934ca9824cc2931a24ccf748c3eaff58a951c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8b934ca9824cc2931a24ccf748c3eaff58a951c..pull/540436/head))
Merge: [`5c840ef0d3cb1567777149433b58b8aa62fa5dcd`](https://github.com/NixOS/nixpkgs/commit/5c840ef0d3cb1567777149433b58b8aa62fa5dcd)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29109893907/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.s3-backups

  :white_check_mark: 3 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.s3-backups

  :white_check_mark: 3 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
