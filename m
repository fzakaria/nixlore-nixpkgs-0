From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: pass distroName using JSON
Date: Sat, 11 Apr 2026 07:56:05 +0000
Message-ID: <506929.r4093547522@nixpkgs.nixlore.dev>
In-Reply-To: <506929@nixpkgs.nixlore.dev>
References: <506929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506929#pullrequestreview-4093547522
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Haven't tested on my system yet, but looks good at first glance.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506929 --package limine.passthru.tests`
Commit: `3a8c4e697ca1d22a8f5fd017a4ad8b96f6d42607`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- limine.passthru.tests.bios
- limine.passthru.tests.checksum
- limine.passthru.tests.distroName
- limine.passthru.tests.secureBoot
- limine.passthru.tests.specialisations
- limine.passthru.tests.uefi

Reviewed-by: ryand56 <ryand56@users.noreply.github.com>
