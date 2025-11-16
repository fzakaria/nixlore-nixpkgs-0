From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 16 Nov 2025 15:35:30 +0000
Message-ID: <439978.rc2532033878@nixpkgs.nixlore.dev>
In-Reply-To: <439978.patch.1547ceaf6ba5@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.patch.1547ceaf6ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2532033878
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -648,6 +648,7 @@
>    ./services/hardware/buffyboard.nix
>    ./services/hardware/ddccontrol.nix
>    ./services/hardware/deepcool-digital-linux.nix
> +  ./services/hardware/dell-bios-fan-control.nix

Could you add a release note?
