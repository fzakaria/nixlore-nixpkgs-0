From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] send: 3.5.1 -> 3.5.2
Date: Thu, 10 Dec 2026 06:59:24 +0000
Message-ID: <600095.c7578044354@nixpkgs.nixlore.dev>
In-Reply-To: <600095@nixpkgs.nixlore.dev>
References: <600095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600095#issuecomment-7578044354
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600095 --tests`
Commit: [`727ca5606a11041db6b49186be30ec42f6fa2d5d`](https://github.com/NixOS/nixpkgs/commit/727ca5606a11041db6b49186be30ec42f6fa2d5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/727ca5606a11041db6b49186be30ec42f6fa2d5d..pull/600095/head))
Merge: [`f9a2d27c0011b52292189b91fdc0dc23029e3e21`](https://github.com/NixOS/nixpkgs/commit/f9a2d27c0011b52292189b91fdc0dc23029e3e21)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/48490720860/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- send.tests.send

  :white_check_mark: 1 package built:

- send

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- send

  :grey_question: 1 package not supported on this runner:

- send.tests.send

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- send

  :grey_question: 1 package not supported on this runner:

- send.tests.send
