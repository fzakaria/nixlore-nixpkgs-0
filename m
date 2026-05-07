From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] incus: 6.23.0 -> 7.0.0
Date: Thu, 07 May 2026 22:01:26 +0000
Message-ID: <517816.c4401509784@nixpkgs.nixlore.dev>
In-Reply-To: <517816@nixpkgs.nixlore.dev>
References: <517816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517816#issuecomment-4401509784
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517816 --additional-package incus-lts --additional-package incus-lts.tests --additional-package incus.client --additional-package incus.tests --additional-package incus-lts.client`
Commit: `a926a17471650313bd4f6ced9131d7c36cdf749b`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 10 packages built:

- incus
- incus-lts
- incus-lts.agent_loader
- incus-lts.client
- incus-lts.doc
- incus-lts.tests
- incus.agent_loader
- incus.client
- incus.doc
- incus.tests
