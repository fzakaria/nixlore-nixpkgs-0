From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Mon, 22 Sep 2025 22:37:22 +0000
Message-ID: <433154.rc2370458786@nixpkgs.nixlore.dev>
In-Reply-To: <433154.rc2277231749@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.rc2277231749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2370458786
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1788,6 +1788,7 @@
>    ./system/activation/activatable-system.nix
>    ./system/activation/activation-script.nix
>    ./system/activation/bootspec.nix
> +  ./system/activation/nixos-init.nix

Done now. Please let me know if you would want some other information in the release note.
