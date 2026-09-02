From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 07:02:26 +0000
Message-ID: <558890.rc3911568168@nixpkgs.nixlore.dev>
In-Reply-To: <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.patch.fb0d03977c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3911568168
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1,23 +1,17 @@
>  lib: self: super:
> -

How did you format this file?
Please use `nixfmt`(nixfmt-tree) to format it.
