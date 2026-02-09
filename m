From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-source: init
Date: Mon, 09 Feb 2026 02:47:56 +0000
Message-ID: <482877.rc2780353275@nixpkgs.nixlore.dev>
In-Reply-To: <482877.rc2780305357@nixpkgs.nixlore.dev>
References: <482877@nixpkgs.nixlore.dev> <482877.rc2780305357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482877#discussion_r2780353275
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
> @@ -0,0 +1,216 @@
> +{

I just did the opposite with Dart. I'm not actually very familiar with these things; currently it's using gcc and not built for Darwin. I think I'll consider that later.
