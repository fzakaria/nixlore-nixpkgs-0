From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normalize: fix build on gcc15
Date: Thu, 01 Jan 2026 20:43:58 +0000
Message-ID: <475899.r3622042963@nixpkgs.nixlore.dev>
In-Reply-To: <475899@nixpkgs.nixlore.dev>
References: <475899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475899#pullrequestreview-3622042963
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested kdePackages.k3b builds successfully with this fix

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475899`
Commit: `487f74ad579999791710f3abe27446f374b401e8`

---
### `x86_64-linux`

:white_check_mark: 5 packages built:

- kdePackages.k3b
- kdePackages.k3b.debug
- kdePackages.k3b.dev
- kdePackages.k3b.devtools
- normalize

Reviewed-by: erichelgeson <erichelgeson@users.noreply.github.com>
