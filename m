From: "markasoftware" <markasoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zingo-pc: init at 2.0.28-204
Date: Sat, 15 Aug 2026 19:01:30 +0000
Message-ID: <541239.rc3790042440@nixpkgs.nixlore.dev>
In-Reply-To: <541239.rc3789787147@nixpkgs.nixlore.dev>
References: <541239@nixpkgs.nixlore.dev> <541239.rc3789787147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239#discussion_r3790042440
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zingo-pc/package.nix b/pkgs/by-name/zi/zingo-pc/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +        "zcash"
> +        "wallet"
> +      ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "Shielded Zcash light-client wallet.";

fixed
