From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bentopdf: map vhost via lib.mkDefault
Date: Mon, 20 Jul 2026 21:51:20 +0000
Message-ID: <543983.c5027635104@nixpkgs.nixlore.dev>
In-Reply-To: <543983@nixpkgs.nixlore.dev>
References: <543983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543983#issuecomment-5027635104
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543983 --additional-package nixosTests.bentopdf.caddy --additional-package nixosTests.bentopdf.nginx`
Commit: `4d709c3805a43d5afaaa48ca76d7161e320a4981`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.bentopdf.caddy
- nixosTests.bentopdf.nginx
