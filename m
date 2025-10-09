From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pmount: init module
Date: Thu, 09 Oct 2025 04:28:26 +0000
Message-ID: <439935.rc2415538395@nixpkgs.nixlore.dev>
In-Reply-To: <439935.patch.5054f454a0b4@nixpkgs.nixlore.dev>
References: <439935@nixpkgs.nixlore.dev> <439935.patch.5054f454a0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439935#discussion_r2415538395
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -288,6 +288,7 @@
>    ./programs/partition-manager.nix
>    ./programs/pay-respects.nix
>    ./programs/plotinus.nix
> +  ./programs/pmount.nix

Please add a release note
