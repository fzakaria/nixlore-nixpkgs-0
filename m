From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Fri, 26 Sep 2025 10:07:42 +0000
Message-ID: <444295.rc2381790669@nixpkgs.nixlore.dev>
In-Reply-To: <444295.rc2381731746@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev> <444295.rc2381731746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#discussion_r2381790669
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  python3,

True, thanks, my linter also suggested to remove it.
