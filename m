From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.11] librenms: backport fix for CVE-2026-6204
Date: Tue, 14 Apr 2026 16:19:22 +0000
Message-ID: <510012.c4245477043@nixpkgs.nixlore.dev>
In-Reply-To: <510012@nixpkgs.nixlore.dev>
References: <510012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510012#issuecomment-4245477043
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510012 --additional-package librenms.passthru.tests`
Commit: `bc89367e0ef174931b298224ef3882e3b43ebc96`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- librenms
- librenms.passthru.tests.librenms
