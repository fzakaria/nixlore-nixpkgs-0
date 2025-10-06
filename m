From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] alertmanager-ntfy: 1.0.1 -> 1.0.2
Date: Mon, 06 Oct 2025 16:35:01 +0000
Message-ID: <449184.c3372711317@nixpkgs.nixlore.dev>
In-Reply-To: <449184@nixpkgs.nixlore.dev>
References: <449184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449184#issuecomment-3372711317
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449184 -a alertmanager-ntfy.tests`
Commit: [`2cf90f0c7bfa87991e81a4c0fb5438ac8893517a`](https://github.com/NixOS/nixpkgs/commit/2cf90f0c7bfa87991e81a4c0fb5438ac8893517a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cf90f0c7bfa87991e81a4c0fb5438ac8893517a..pull/449184/head))
Merge: [`06c8409a280517cc3ff2599ff3e639274944249b`](https://github.com/NixOS/nixpkgs/commit/06c8409a280517cc3ff2599ff3e639274944249b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18287511306

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- alertmanager-ntfy
- alertmanager-ntfy.tests.alertmanager-ntfy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- alertmanager-ntfy

  :grey_question: 1 package not supported by the current system:

- alertmanager-ntfy.tests.alertmanager-ntfy

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- alertmanager-ntfy

  :grey_question: 1 package not supported by the current system:

- alertmanager-ntfy.tests.alertmanager-ntfy

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- alertmanager-ntfy

  :grey_question: 1 package not supported by the current system:

- alertmanager-ntfy.tests.alertmanager-ntfy
