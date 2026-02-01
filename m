From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various repart image simplifications
Date: Sun, 01 Feb 2026 15:35:55 +0000
Message-ID: <485954.rc2751421812@nixpkgs.nixlore.dev>
In-Reply-To: <485954.patch.5b822cf49fad@nixpkgs.nixlore.dev>
References: <485954@nixpkgs.nixlore.dev> <485954.patch.5b822cf49fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485954#discussion_r2751421812
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-verity-store.nix b/nixos/modules/image/repart-verity-store.nix
> @@ -78,6 +78,7 @@ in
>          '';
>        };
>      };
> +

nit: superfluous diff
