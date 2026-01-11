From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qui: init
Date: Sun, 11 Jan 2026 15:13:32 +0000
Message-ID: <478674.rc2679701489@nixpkgs.nixlore.dev>
In-Reply-To: <478674.patch.c7724c27befb@nixpkgs.nixlore.dev>
References: <478674@nixpkgs.nixlore.dev> <478674.patch.c7724c27befb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478674#discussion_r2679701489
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qui.nix b/nixos/tests/qui.nix
> @@ -0,0 +1,18 @@
> +{ lib, ... }:
> +
> +{
> +  name = "qui";
> +  meta.maintainers = [ ];

Add yourself here
