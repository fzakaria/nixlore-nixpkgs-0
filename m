From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyre-fonts: 2.005 -> 2.501; modernize
Date: Tue, 10 Feb 2026 18:45:47 +0000
Message-ID: <467432.r3780862474@nixpkgs.nixlore.dev>
In-Reply-To: <467432@nixpkgs.nixlore.dev>
References: <467432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467432#pullrequestreview-3780862474
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467432`
Commit: `c9d70a11beb68b4b926aa35e6b27304e5d63d501`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- gyre-fonts

Now it works. I wonder however, if we should do anything to ensure the upstream binary release doesn't change again? On the other hand, we will likely get a bug report if that happens.

Reviewed-by: dwt <dwt@users.noreply.github.com>
