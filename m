From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Mon, 17 Nov 2025 04:26:19 +0000
Message-ID: <439978.rc2532656319@nixpkgs.nixlore.dev>
In-Reply-To: <439978.rc2532033878@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.rc2532033878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2532656319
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

If you push the updates by nov 24th and ping me, I don't see any issues with adding this to 25.11. (branchoff is scheduled for 25th)
