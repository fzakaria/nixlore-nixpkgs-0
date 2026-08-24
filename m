From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Nushell updates
Date: Mon, 24 Aug 2026 16:43:17 +0000
Message-ID: <556007.rc3845538682@nixpkgs.nixlore.dev>
In-Reply-To: <556007.patch.c132f4a0b426@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev> <556007.patch.c132f4a0b426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007#discussion_r3845538682
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/plugins/semver/package.nix b/pkgs/by-name/nu/nushell/plugins/semver/package.nix

semver can be removed since version 0.114.0 of nushell supports it natively
https://www.nushell.sh/blog/2026-07-04-nushell_v0_114_0.html#semver-is-a-real-value-now
