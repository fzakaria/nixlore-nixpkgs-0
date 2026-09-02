From: "GIP2000" <GIP2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 18:23:26 +0000
Message-ID: <558890.rc3917314492@nixpkgs.nixlore.dev>
In-Reply-To: <558890.rc3911568168@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.rc3911568168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917314492
X-GitHub-Login: GIP2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1,23 +1,17 @@
>  lib: self: super:
> -

I ran `nix fmt` I ran it again, still didn't go away? 

I ran `nix-shell --run treefmt` it didn't make any changes.

should I do someting else?
