From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] hydra: 0-unstable-2026-11-24 -> 0-unstable-2026-12-03
Date: Thu, 03 Dec 2026 21:51:48 +0000
Message-ID: <597219.c7393404406@nixpkgs.nixlore.dev>
In-Reply-To: <597219@nixpkgs.nixlore.dev>
References: <597219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597219#issuecomment-7393404406
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597219 --tests`
Commit: `4c8c1641b1f9d35813aec6a50d6034aacb5146c3`

---
### `x86_64-linux`

  ✅ 1 test built:

- hydra.tests.hydra (hydra-ws.tests.hydra, hydra-evaluator.tests.hydra, hydra-ad-hoc.tests.hydra)

  ✅ 6 packages built:

- hydra-builder
- hydra-ad-hoc
- hydra-queue-runner
- hydra-ws
- hydra-evaluator
- hydra

---
### `aarch64-linux`

  ✅ 1 test built:

- hydra.tests.hydra (hydra-queue-runner.tests.hydra, hydra-ws.tests.hydra, hydra-ad-hoc.tests.hydra, hydra-evaluator.tests.hydra)

  ✅ 6 packages built:

- hydra-ws
- hydra-builder
- hydra-queue-runner
- hydra-evaluator
- hydra-ad-hoc
- hydra

---
### `aarch64-darwin`

  ✅ 1 package built:

- hydra-builder
