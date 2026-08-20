From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pdfding: 1.12.0 -> 1.13.0
Date: Thu, 20 Aug 2026 14:12:46 +0000
Message-ID: <554681.c5357078895@nixpkgs.nixlore.dev>
In-Reply-To: <554681@nixpkgs.nixlore.dev>
References: <554681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554681#issuecomment-5357078895
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 554681 -p pdfding -p pdfding.passthru.tests.basic -p pdfding.passthru.tests.s3-backups -p pdfding.passthru.tests.postgres`
Commit: [`24f1048cc2a0dca1d85c0a0345ff7836fefa2e69`](https://github.com/NixOS/nixpkgs/commit/24f1048cc2a0dca1d85c0a0345ff7836fefa2e69) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24f1048cc2a0dca1d85c0a0345ff7836fefa2e69..pull/554681/head))
Merge: [`2e562cb2f4faf3e16b8a0190552eda01d6328626`](https://github.com/NixOS/nixpkgs/commit/2e562cb2f4faf3e16b8a0190552eda01d6328626)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/32376785112/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.postgres

  :white_check_mark: 3 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.s3-backups

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres
- pdfding.passthru.tests.s3-backups
