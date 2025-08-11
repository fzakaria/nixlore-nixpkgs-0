From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 11 Aug 2025 16:52:29 +0000
Message-ID: <432529.rc2267424222@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2267102929@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2267102929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2267424222
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -47,6 +47,10 @@
>    ./config/xdg/sounds.nix
>    ./config/xdg/terminal-exec.nix
>    ./config/zram.nix
> +  ./contracts/default.nix

Not in the type field as far as I grepped.
