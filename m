From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: update, pin rails
Date: Wed, 17 Sep 2025 20:30:55 +0000
Message-ID: <443679.rc2356701053@nixpkgs.nixlore.dev>
In-Reply-To: <443679.rc2355254889@nixpkgs.nixlore.dev>
References: <443679@nixpkgs.nixlore.dev> <443679.rc2355254889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443679#discussion_r2356701053
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
> @@ -1799,336 +1800,86 @@
> [...]
>      platforms = [ ];
>      source = {
>        remotes = [ "https://rubygems.org" ];
> -      sha256 = "0622rwsn5i0m5xcyzdn86l68wgydqwji03lqixdfm1f1xdfqrq0d";
> +      sha256 = "1sg0yzhzja2lw48w5l23l3612pig5c2x4hf883c8bgz0rvr81di1";
>        type = "gem";
>      };
> -    version = "1.4.0";

not in Gemfile
