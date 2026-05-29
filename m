From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] forgejo-runner: 12.10.1 -> 12.10.2
Date: Fri, 29 May 2026 22:49:48 +0000
Message-ID: <525757.r4393305279@nixpkgs.nixlore.dev>
In-Reply-To: <525757@nixpkgs.nixlore.dev>
References: <525757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525757#pullrequestreview-4393305279
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`forgejo-runner` evals to the same store hash as on `master`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525757 --additional-package forgejo-runner.tests`
Commit: `846af8382e99ddf929cd1372a6614b092fbfbf76`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- forgejo-runner
- forgejo-runner.tests.lts (forgejo-runner.tests.latest)

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
