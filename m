From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [25.11] coredns: 1.13.2 -> 1.14.3
Date: Fri, 29 May 2026 08:57:42 +0000
Message-ID: <521975.r4388143500@nixpkgs.nixlore.dev>
In-Reply-To: <521975@nixpkgs.nixlore.dev>
References: <521975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521975#pullrequestreview-4388143500
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, checked the changelogs it seems fine for a backport.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521975 --additional-package coredns.tests`
Commit: `e4daa0d7be238d3214faa3d9f8979982d80459e3`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- coredns
- coredns.tests.coredns-external-plugins
- coredns.tests.kubernetes-multi-node
- coredns.tests.kubernetes-single-node
- kuma
- kuma-experimental

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
