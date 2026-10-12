From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencloud: introduce opencloud-production package
Date: Mon, 12 Oct 2026 06:54:46 +0000
Message-ID: <555011.rc4245356759@nixpkgs.nixlore.dev>
In-Reply-To: <555011.rc4244932906@nixpkgs.nixlore.dev>
References: <555011@nixpkgs.nixlore.dev> <555011.rc4244932906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555011#discussion_r4245356759
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencloud/production.nix b/pkgs/by-name/op/opencloud/production.nix
> @@ -0,0 +1,13 @@
> +import ./generic.nix {
> +  version = "7.2.3";

I'm running the updates now.
