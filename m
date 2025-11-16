From: "rickyelopez" <rickyelopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 16 Nov 2025 22:07:26 +0000
Message-ID: <439978.rc2532273312@nixpkgs.nixlore.dev>
In-Reply-To: <439978.rc2532033878@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.rc2532033878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2532273312
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -648,6 +648,7 @@
>    ./services/hardware/buffyboard.nix
>    ./services/hardware/ddccontrol.nix
>    ./services/hardware/deepcool-digital-linux.nix
> +  ./services/hardware/dell-bios-fan-control.nix

sure I can do that. Forgive my ignorance, but which set of release notes does this belong in? Does this go straight into the newest (rl-2605.md)?
