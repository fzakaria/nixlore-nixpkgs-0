From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] kanidm_1_9: init at 1.9.0
Date: Tue, 17 Feb 2026 13:02:01 +0000
Message-ID: <491283.c3914587877@nixpkgs.nixlore.dev>
In-Reply-To: <491283@nixpkgs.nixlore.dev>
References: <491283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491283#issuecomment-3914587877
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491283 --additional-package kanidm_1_9.passthru.tests`
Commit: `e041c481526d030a520c841be2f15b62fc3ed736`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- kanidmWithSecretProvisioning_1_9
- kanidm_1_9
- kanidm_1_9.passthru.tests.kanidm
- kanidm_1_9.passthru.tests.kanidm-provisioning
