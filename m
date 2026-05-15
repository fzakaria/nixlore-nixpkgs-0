From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-job: 0.5.2 -> 0.6.0
Date: Fri, 15 May 2026 20:26:07 +0000
Message-ID: <520565.c4463293518@nixpkgs.nixlore.dev>
In-Reply-To: <520565@nixpkgs.nixlore.dev>
References: <520565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520565#issuecomment-4463293518
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520565 -a nixosTests.radicle-ci-broker`
Commit: [`3ac6f7f1fdaea9e97700885413ed20512d583bf7`](https://github.com/NixOS/nixpkgs/commit/3ac6f7f1fdaea9e97700885413ed20512d583bf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ac6f7f1fdaea9e97700885413ed20512d583bf7..pull/520565/head))
Merge: [`66ba200b56cb9a87de8b4c8b5f0dc71a467b8d72`](https://github.com/NixOS/nixpkgs/commit/66ba200b56cb9a87de8b4c8b5f0dc71a467b8d72)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25937980683

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
