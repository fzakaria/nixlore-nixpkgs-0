From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bolt-launcher: 0.19.1 -> 0.20.0
Date: Mon, 29 Sep 2025 12:44:13 +0000
Message-ID: <447008.rc2387808559@nixpkgs.nixlore.dev>
In-Reply-To: <447008.rc2387785169@nixpkgs.nixlore.dev>
References: <447008@nixpkgs.nixlore.dev> <447008.rc2387785169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447008#discussion_r2387808559
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -64,10 +65,10 @@ let
>        libz
>        cef
>        jdk17
> +      pkg-config

Take a look here: https://github.com/Adamcake/Bolt/commit/c1939b31fd27da20c3ebce7ba796b6debf8f9ddc
