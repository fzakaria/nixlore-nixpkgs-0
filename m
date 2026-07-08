From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sunshine: modernize, remove `cudatoolkit`
Date: Wed, 08 Jul 2026 07:03:37 +0000
Message-ID: <539485.c4912230124@nixpkgs.nixlore.dev>
In-Reply-To: <539485@nixpkgs.nixlore.dev>
References: <539485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539485#issuecomment-4912230124
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539485 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package sunshine --package sunshine.tests`
Commit: `023e25b47777c1a06557779351a0d04109801783`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sunshine
- sunshine.tests.sunshine
