From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn-4: init at 4.0.0.beta15
Date: Mon, 01 Jun 2026 08:14:11 +0000
Message-ID: <525633.rc3332637492@nixpkgs.nixlore.dev>
In-Reply-To: <525633.rc3332611865@nixpkgs.nixlore.dev>
References: <525633@nixpkgs.nixlore.dev> <525633.rc3332611865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525633#discussion_r3332637492
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn-4/default.nix b/pkgs/development/python-modules/flash-attn-4/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      maintainers = with lib.maintainers; [
> +        GaetanLepage
> +        prince213
> +      ];
> +    };
> +  });
> +in
> +self

Oh yes good catch. Done.
