From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfding: 1.14.0 -> 1.14.1
Date: Sun, 25 Oct 2026 03:08:34 +0000
Message-ID: <578610.c6392794374@nixpkgs.nixlore.dev>
In-Reply-To: <578610@nixpkgs.nixlore.dev>
References: <578610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578610#issuecomment-6392794374
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5f60c00`](https://github.com/Defelo/nixpkgs-review-gha/commit/5f60c005cbf4fa124091567bfe7aa21cedc453a6))

Command: `nixpkgs-review pr 578610 -p pdfding -p pdfding.passthru.tests.basic -p pdfding.passthru.tests.postgres`
Commit: [`9ab126889313d6ec255ce20380fe99b8ec7c6f38`](https://github.com/NixOS/nixpkgs/commit/9ab126889313d6ec255ce20380fe99b8ec7c6f38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ab126889313d6ec255ce20380fe99b8ec7c6f38..pull/578610/head))
Merge: [`aa78472227efd766bb9728ac88a947eaea176aca`](https://github.com/NixOS/nixpkgs/commit/aa78472227efd766bb9728ac88a947eaea176aca)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/40156395072/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- pdfding
- pdfding.passthru.tests.basic
- pdfding.passthru.tests.postgres

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pdfding.passthru.tests.postgres

  :white_check_mark: 2 packages built:

- pdfding
- pdfding.passthru.tests.basic
